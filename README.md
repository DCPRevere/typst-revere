# Revere: a library for typesetting Latin liturgy in Typst

Revere is a Typst library for bilingual Latin and vernacular liturgical
documents in the traditional Roman rite. It covers orders of service, missals,
prayer cards and devotional sheets.

Version 0.3.0 needs Typst 0.15. See [CHANGELOG.md](CHANGELOG.md).

## Installing

Until the package is on Typst Universe, clone it into Typst's local packages
(this is the path on Linux; Typst's documentation gives the others):

```bash
git clone --branch v0.3.0 https://github.com/DCPRevere/typst-revere \
  ~/.local/share/typst/packages/preview/revere/0.3.0
```

Install the [fonts](#fonts) too. Typst only warns when a font is missing, and
sets the text in another.

## Quick start

```typst
#import "@preview/revere:0.3.0": *

#show: booklet-setup.with(title: "The Holy Baptism of John Smith")

#title-page("John Smith", none, "1 January 2027", "St Mary's", "London",
            lead: "The Holy Baptism of")
#pagebreak()

#liturgical-heading(1, [At the Door of the Church])
#dialogue(..texts.adiutorium)
#celebrant(..texts.oremus)
#collect([Omnípotens sempitérne Deus…], [Almighty and everlasting God…])
#bilingual-text(texts.pater-noster)

#back-cover()
```

## What the library does for you

- **Languages.** Every bilingual element marks its left column as Latin and its
  right column as the vernacular. Hyphenation and quotation marks follow each
  language, so English is never broken by Latin rules.
- **Headings.** Every heading is a real Typst heading. Each one becomes a PDF
  bookmark, `outline()` can build a table of contents from them, and they are
  tagged for screen readers. They are sticky, so a heading never ends a page on
  its own.
- **Response with versicle.** ℣ and ℟ pairs, blessings, readings and collect
  endings are unbreakable, so a lone ℟ never opens a page.
- **Saddle stitching.** `back-cover()` pads a booklet with blank pages to a
  multiple of four.
- **Common texts.** `texts` holds Latin and traditional English for the
  common prayers. Each prayer is typed once and printed the same way
  everywhere.
- **Rites.** Propers, commemorations, the Passion with its sigla, sequences in
  stanzas, litanies across both columns, and chants sung three times.
- **Scores.** `score` sets chant or music engraved elsewhere. The library ships
  no music and runs no engraver.
- **Print.** Bleed and crop marks, printer's spreads, and a large-print
  edition from the same source.
- **Accessibility.** A document with a regular heading outline compiles as
  PDF/UA-1 (`--pdf-standard ua-1`).

## Document settings

A document states its conventions once. The wrappers set them, and
`configure` changes them from any point on:

| Setting | Default | Meaning |
|---------|---------|---------|
| `latin-style` | `"italic"` in booklets, `"normal"` elsewhere | Latin in italic (missal style) or upright |
| `vernacular` | `"en"` | ISO 639 code of the right-hand column and the rubrics |
| `gutter` | `10mm` | Space between the columns |
| `languages` | `"both"` | `"latin"` or `"vernacular"` sets one column only, full width |
| `hanging-indent` | `true` | Wrapped ℣ and ℟ lines align with the text after the symbol |
| `bleed` | `0mm` | Bleed beyond the trim on every side. Wrapper only, not `configure` |
| `crop-marks` | `false` | Crop marks in a slug outside the bleed. Wrapper only |

```typst
#import "@preview/revere:0.3.0": *
#configure(latin-style: "normal")   // from here on
#bilingual([…], […], latin-style: "italic")   // this call only
```

Every element takes `gutter: auto` and `latin-style: auto`. `auto` takes the
setting, and an explicit value wins. An unknown setting or value is an error,
not a silent default.

## Modules

### settings.typ
- `configure(..)` changes the settings.
- `settings` is the state that holds them. Read it inside `context`.

### colours.typ
The palette, with print mode support. `--input print=true` gives a white
background.

- `gold`, `rubric-red`, `black` (#1a1a1a), `cream`, `spot-gold`, `print-mode`.
- `foil(content)` renders in gold and marks the content for foil stamping. It
  produces no spot separation, so supply foil artwork separately.
- `colours-card` and `colours-missal` are preset palettes.

### symbols.typ
- `sym-versicle()` gives ℣, `sym-response()` gives ℟, `sym-cross()` gives ✠ and
  `sym-dagger()` gives †. Each takes `colour:`.
- `sym-V`, `sym-R`, `sym-cross-gold` and `sym-cross-red` are pre-coloured
  **content**, not functions. Write `#sym-V`, never `#sym-V()`.
- `font-symbol` and `font-cross` are the font stacks for these glyphs. Noto
  Serif lacks ✠ (U+2720), so keep a font that carries it installed, such as
  Symbola.

### typography.typ
- `font-libertinus` (the default) and `font-garamond` are the two font stacks.
- `sizes` is the size scale and `leading-body` is the line spacing (0.65em).
- Text helpers: `body-text`, `rubric-text`, `title-text`, `subtitle-text`.
  Each takes `font: none` by default, which inherits the document font.
- `liturgical-dropcap` sets a drop capital.
- `liturgical-heading(level, title, appearance:, reference:)`:
  - `level` is the heading's place in the outline.
  - `appearance` (1–3) is how it is drawn, and follows `level` by default.
    Separate the two to keep a regular outline without changing the look.
  - `reference` prints a small italic line under the heading.
- `section-heading(latin, english, level: 2)` is a heading with a Latin
  half and an English half. The English is the bookmark.
- `styled-heading(level, body, draw)` builds your own heading style on the same
  machinery.

### bilingual.typ
- `parallel(..cells)` is the two-column grid that everything is built on.
  Cells alternate Latin, vernacular, Latin, vernacular.
- `latin-text` and `vernacular-text` mark a single-language run.
- `bilingual(latin, english)` is the standard parallel paragraph.
- `bilingual-dropcap` puts a drop capital on both columns;
  `bilingual-dropcap-latin` puts one on the Latin column only.
- `bilingual-rubric` is a rubric in both languages.
- `celebrant` gives a ℣ line and `people` a ℟ line in bold.
- `dialogue` gives a ℣ with its ℟, kept together. `dialogue-single` is the
  same in one language.
- `marked(symbol, body)` sets a line after ℣, ℟ or a siglum, with the hanging
  indent when the setting is on. Use it for any new marked element.

### liturgical.typ
| Group | Functions |
|-------|-----------|
| Rubrics | `rubric`, `posture`, `note`, `crossref`, `instruction` |
| Readings | `reading`, `gospel` |
| Mass | `institution`, `ordinary(dropcap:, level:)`, `ordinary-dropcap`, `chant`, `alleluia` |
| Psalms | `antiphon`, `psalm-verse`, `gloria-patri` |
| Litanies | `litany` |
| Prayers | `collect(conclusion:)`, `conclusions`, `amen` |
| Blessings | `blessing`, `triple-invocation` |
| Annotations | `scripture-ref`, `seasonal`, `indulgence`, `imprimatur(nihil-obstat:)` |
| Other | `speaker`, `speaker-bilingual`, `music-reference`, `colophon` |

`collect` takes a `conclusion:` from `conclusions`, chosen by the prayer. An
unknown key is an error.

| Key | When to use it |
|-----|----------------|
| `short` | Addressed to the Father; the short form of the Ritual |
| `long` | Addressed to the Father; Mass and Office |
| `eiusdem` | The Holy Ghost is named in the prayer |
| `per-eundem` / `per-eundem-short` | The Son is named in the prayer |
| `per-eundem-eiusdem` | Both are named |
| `qui-tecum` / `qui-tecum-short` | The Son is named at the end of the prayer |
| `qui-vivis` / `qui-vivis-short` | Addressed to the Son |
| `none` | No conclusion |
| `holy-spirit` | Deprecated alias of `per-eundem-eiusdem` |

Liturgical text is black. Red is kept for rubrics, labels and symbols, as in
the printed books, so the label "Ant." is red but the antiphon is black.

### texts.typ: the common prayers
Imported as the namespace `texts`. A prayer is a dictionary with `title`,
`latin` and `english`. A versicle and its response are an array of four, in the
order `dialogue` takes.

```typst
#import "@preview/revere:0.3.0": *
#bilingual-text(texts.ave-maria)
#bilingual-text(texts.confiteor(to-priest: false))
#dialogue(..texts.dominus-vobiscum)
#celebrant(..texts.oremus)
#bilingual-text(texts.marian-antiphons.alma-redemptoris-mater)
```

The module holds:
- **Prayers:** `signum-crucis`, `pater-noster`, `ave-maria`, `gloria-patri`,
  `credo-apostolorum`, `confiteor(to-priest:)` and `sub-tuum`.
- **Versicles and responses:** `dominus-vobiscum`, `adiutorium`,
  `domine-exaudi`, `requiem`, `benedicamus` and `oremus`.
- **Antiphons of Our Lady:** `marian-antiphons`, which holds
  `alma-redemptoris-mater`, `ave-regina-caelorum`, `regina-caeli` and
  `salve-regina`.

The conventions are these:
- **Latin wording** is that of the 1962 typical editions, with the accents
  marked, the ligatures æ and œ, and i for j.
- **English** is the traditional English of the hand missals: thou and thee,
  Thy capitalised for God, and "Holy Ghost".

### propers.typ: the proper of the Mass
The texts are the document's; these set them in the missal's form, with a red
label in each column.

- `proper(kind, ..parts, reference:)`. `kind` is a key of `proper-names`
  (`introitus`, `graduale`, `alleluia`, `tractus`, `sequentia`, `offertorium`,
  `communio`, `oratio`, `secreta`, `postcommunio`, `lectio`, `epistola`,
  `evangelium`) or `(latin, english)` for any other label. Each part is
  `(latin, english)`, or `("V", latin, english)` / `("R", latin, english)` for
  a verse.
- `introit(antiphon-l, antiphon-e, verse-l, verse-e, reference:,
  verse-reference:, gloria-patri: true, repeat: true)`. Turn the Gloria Patri
  off in Passiontide and at Requiems.
- `proper-label(kind, reference:)` is the label alone.
- `commemorations(..orations, conclusion:)` follows the collect of the day: it
  prints "Orémus", then each oration (`(latin, english)` or `(title, latin,
  english)`), and the conclusion and Amen after the last only. The conclusion
  is `"long"` unless you give another.

```typst
#import "@preview/revere:0.3.0": *
#collect([Deus, qui…], [O God, who…])
#commemorations(([Commemoratio S. Ioannis], [Prima…], [The first…]))
```

### rites.typ: elements of particular rites
- `passion(..parts, roles:, key: true)`. Each part is `(role, latin, english)`,
  with role `"christus"`, `"chronista"` or `"synagoga"`; each line carries its
  siglum (✠, C., S.) and the columns stay in step. `passion-roles` holds the
  sigla and names; pass a dictionary of the same shape to change them.
  `passion-key()` prints the key alone.
- `stanzas(..pairs, numbered: false)` sets a sequence or hymn, each stanza
  `(latin, english)`, as arrays of lines or content with `\` breaks. A stanza
  never splits.
- `litany-columns(..invocations, response:, columns: 2)` runs a litany down
  both columns with the response to the right. An item is content, or
  `(invocation, response)` for its own response (`none` for none). It is kept
  on one page; split a longer litany into one call per page.
- `triple-chant(v-l, v-e, r-l, r-e, times: 3, step:)` indents each repetition
  a step further, for the Lumen Christi and the Ecce lignum Crucis.

### music.typ: scores
The library ships no music. Engrave with Gregorio, LilyPond or anything else,
export SVG, PDF or PNG, and pass the image in:

```typst no-run
#score(image("introit.svg"), label: [Introitus · VII], reference: [Ps. 46:2],
       translation: [O clap your hands…], source: [Graduale Romanum, 1961])
#score(image("dies-irae-1.svg"), image("dies-irae-2.svg"), label: [Sequentia])
#score(image("communio.svg"), translation: […], beside: true, width: 90%)
```

Each image is kept whole. Several images run one after another, across pages
if need be. `beside: true` sets the score in the Latin column with the
translation beside it. Pass `image(...)` from the document, never a path: a
path would resolve against the library's files.

Give each image an `alt:` description. PDF/UA-1 refuses an image without one.

In single-language mode the music is always set, at full width. `"vernacular"`
puts the translation below it, and `"latin"` omits the translation.

## Templates

A document may apply only one wrapper.

### templates/booklet.typ: A5, saddle-stitched
`booklet-setup` takes these options:
- `title`, `running-head`, `author` and `keywords`.
- `vernacular`, `latin-style`, `gutter` and `languages`.
- `bleed` and `crop-marks`.
- `header-from` and `footer-from`.
- `font` and `size`.

Its other functions:
- `title-page(person-1, person-2, date, venue, city, lead:, conjunction:)`. Pass
  `none` for `person-2` to print one name.
- `ceremony-title-page` and `participants-list`.
- `back-cover(body:, multiple: 4)`, which you call last.

### templates/card.typ: A4 prayer cards
`prayer-cards` is the wrapper and `card-face` draws one card. The card title is
a level-1 heading. The template also has `card-page`, `border-frame`,
`card-header` and `card-footer`. It takes `languages`, `bleed` and
`crop-marks`.

### templates/sheet.typ: A4 devotional sheets
`devotional-sheet` is the wrapper. Its titles are headings: `sheet-title`,
`sheet-title-bilingual` and `hymn-title`. It also has `divider`,
`cross-divider`, `verse`, `hymn-columns` and the page presets `sheet-page` and
`sheet-page-compact`.

### templates/small-card.typ: A6 memorial and Mass cards
`small-card-setup(paper: "a6", bleed:, crop-marks:, ..)` is the wrapper; each
`pagebreak()` starts the next side.
- `memorial-card(name, dates:, photo:, lead:, closing:)`.
- `mass-card(intention, requested-by:, lead:, signature-lines: true, ..)`.

The customary English wording is the default; every line can be replaced.

### templates/print.typ: print production
- `bleed:` and `crop-marks:` on every wrapper. The page grows by the bleed and
  a slug, and the marks sit in the slug, outside the bleed.
- `impose(pdf, paper: "a5")` gives printer's spreads for saddle
  stitching: print double-sided, flip on the short edge, fold, staple.
- `enlarge(pdf, paper: "a4")` gives a large-print edition with the
  same pagination: A5 to A4 sets 9pt as 12.7pt.

Both read a finished PDF. Build the document, then a one-line document:

```typst no-run
#import "@preview/revere:0.3.0": *
#impose(read("booklet.pdf", encoding: none))
```

The page count is read from a PDF that Typst made, and a wrong `pages:` is an
error. For a PDF from another program, give `pages:`.

`paper-sizes`, `trim-size` and `print-page` are the parts they are built from.

## Tests

```bash
tests/run.sh
```

- `showcase.typ` uses every element but the small cards and the print tools.
- `smoke/` applies each document wrapper.
- `tests/*.typ` holds assertions on the texts, conclusions, settings and print
  sizes.
- `tests/output.sh` checks what is printed, and that bad input is refused.

## Fonts

| Font | Used for | Where to get it |
|------|----------|-----------------|
| Libertinus Serif | The default text font | [Releases](https://github.com/alerque/libertinus/releases) |
| EB Garamond | `font-garamond` | [EBGaramond12](https://github.com/octaviopardo/EBGaramond12) |
| Noto Serif | ℣, ℟ and † | [Google Fonts](https://fonts.google.com/noto/specimen/Noto+Serif) |
| Symbola 2.60 | ✠ | The package `fonts-symbola` on Debian and Ubuntu |
| DejaVu Sans | ✠ without Symbola | [DejaVu Fonts](https://dejavu-fonts.github.io) |

## Known gaps

- **Vernacular texts.** The common texts are in Latin and English only. Another
  vernacular sets `vernacular:` correctly for hyphenation, but its texts must be
  supplied by the document.
- **Seasonal antiphons.** `texts.marian-antiphons` holds the antiphons without
  their seasonal versicles and prayers. The document chooses the one in season.
- **The Dominican Confiteor.** Only the Roman form is included.
- **Proofreading.** The common texts have not yet been read through by an
  independent Latinist. Please check them before printing, and report errors.

## Licence

MIT. See [LICENSE](LICENSE).
