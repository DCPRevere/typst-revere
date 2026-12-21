#!/usr/bin/env bash
# Checks of what the library prints, and of what it refuses. An assert inside
# Typst cannot see either: these compile small documents and read the result.
#
#   tests/output.sh     set FONT_DIR (absolute) to use only the fonts there

set -uo pipefail
cd "$(dirname "$0")/.."
if [ -n "${FONT_DIR:-}" ]; then FONT_ARGS=(--ignore-system-fonts --font-path "$FONT_DIR"); else FONT_ARGS=(); fi

work="$(mktemp -d)"
# Inside the project, because Typst reads nothing outside --root.
src="$(mktemp -d tests/.output-XXXXXX)"
trap 'rm -rf "$work" "$src"' EXIT
fails=0
pass() { echo "  ok    $*"; }
fail() { echo "  FAIL  $*"; fails=$((fails + 1)); }

build() {  # document-body [typst args]; writes $work/out.pdf and $work/err
  printf '#import "/lib.typ": *\n%s\n' "$1" > "$src/main.typ"; shift
  rm -f "$work/out.pdf"
  typst compile --root . "${FONT_ARGS[@]}" "$@" "$src/main.typ" "$work/out.pdf" 2>"$work/err"
}
text() { pdftotext -layout "$work/out.pdf" -; }
prints() {  # name, body, expected words..., with !word for one that must be absent
  local name="$1" body="$2" out w; shift 2
  build "$body" || { fail "$name: $(grep -m1 ^error "$work/err")"; return; }
  out="$(text)"
  for w in "$@"; do
    if [ "${w:0:1}" = "!" ]; then
      grep -qF -- "${w:1}" <<<"$out" && { fail "$name: prints '${w:1}'"; return; }
    else
      grep -qF -- "$w" <<<"$out" || { fail "$name: does not print '$w'"; return; }
    fi
  done
  pass "$name"
}
refuses() {  # name, body, words of the error, [typst args]
  local name="$1" body="$2" want="$3"; shift 3
  if build "$body" "$@"; then fail "$name: accepted"
  elif grep -qF -- "$want" "$work/err"; then pass "$name"
  else fail "$name: wrong error: $(grep -m1 ^error "$work/err")"; fi
}

PIC='image("/tests/fixtures/score.svg", alt: "a score")'
MUSIC='score image'   # the caption inside the fixture

# Single-language mode: the music always stays.
for beside in true false; do
  S="#score($PIC, translation: [ENGLISH], beside: $beside)"
  prints "score, both languages, beside: $beside" "$S" "$MUSIC" ENGLISH
  prints "score, vernacular, beside: $beside" "#configure(languages: \"vernacular\")$S" "$MUSIC" ENGLISH
  prints "score, Latin, beside: $beside" "#configure(languages: \"latin\")$S" "$MUSIC" '!ENGLISH'
done
D='#dialogue([LATINV], [ENGLISHV], [LATINR], [ENGLISHR])#section-heading("LATINH", "ENGLISHH")'
prints "Latin alone" "#configure(languages: \"latin\")$D" LATINV LATINR LATINH '!ENGLISH'
prints "vernacular alone" "#configure(languages: \"vernacular\")$D" ENGLISHV ENGLISHR ENGLISHH '!LATIN'

build '#set page(width: 400mm)
#commemorations(([Una.], [One.]), ([Altera.], [Two.]))'
n="$(text | grep -c 'Through our Lord Jesus Christ, Thy Son')"
[ "$n" = 1 ] && pass "commemorations: the long conclusion, once" || fail "commemorations: long conclusion printed $n times"

# A litany too long for its line: the response stays whole, at the right.
prints "litany: a wrapped invocation keeps its response whole" \
  '#set page(width: 110mm)
#litany-columns([Sancta María Mater Dei et Virgo vírginum gloriósa,], [Sancta Dei Génitrix,], response: [ora pro nobis.])' \
  "ora pro nobis."
n="$(text | grep -oF 'ora pro nobis.' | wc -l)"
[ "$n" = 2 ] && pass "litany: every response on one line" || fail "litany: $n of 2 responses on one line"

# Bleed and crop marks move the whole page and nothing on it.
gap() { pdftotext -bbox "$work/out.pdf" - | sed 's/[<>"]/ /g' | awk '/HEAD/{h=$5} /BODY/{b=$5} / 1 +\/word/{f=$5} END{printf "%.1f %.1f", b-h, f-b}'; }
B='BODY FOLIO'
W='booklet-setup.with(title: "HEAD", header-from: 1, footer-from: 1'
build "#show: $W)
$B"; plain="$(gap)"
build "#show: $W, bleed: 3mm, crop-marks: true)
$B"; marked="$(gap)"
[ -n "$plain" ] && [ "$plain" = "$marked" ] && pass "bleed: running head and page number stay in place ($plain)" \
  || fail "bleed: head and foot at $marked from the text, not $plain"
size() { pdfinfo "$work/out.pdf" | awk '/^Page size/{printf "%.0fx%.0f", $3*25.4/72, $5*25.4/72}'; }
build '#show: devotional-sheet.with(bleed: 3mm, crop-marks: true)
x'; [ "$(size)" = 232x319 ] && pass "sheet with bleed: 232x319mm" || fail "sheet with bleed: $(size)mm"
build '#show: devotional-sheet.with(margins: sheet-page-compact)
x'; [ "$(size)" = 210x297 ] && pass "sheet: 210x297mm" || fail "sheet: $(size)mm"

# Bad input is an error, never a silent loss.
P='read("/tests/fixtures/booklet.pdf", encoding: none)'
refuses "impose refuses a wrong page count" "#impose($P, pages: 4)" "the PDF has 6 pages, not 4"
refuses "enlarge refuses a wrong page count" "#enlarge($P, pages: 4)" "the PDF has 6 pages, not 4"
refuses "impose asks for a count it cannot read" '#impose(bytes("%PDF-1.4"))' "give it, as pages: 16"
refuses "configure refuses bleed" '#configure(bleed: 3mm)' "document wrapper"
refuses "configure refuses crop marks" '#configure(crop-marks: true)' "document wrapper"

exit $((fails > 0))
