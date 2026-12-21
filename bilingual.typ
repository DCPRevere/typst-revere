// Two-column bilingual layout for Latin/vernacular liturgical texts
//
// Every bilingual element is built on `parallel`, which marks the left column
// as Latin and the right as the vernacular. Typst hyphenates by language, so
// without this the English column was broken by Latin rules ("Throu-gh").
//
// `gutter: auto` and `latin-style: auto` take the document settings; see
// settings.typ.

#import "colours.typ": (rubric-red, gold)
#import "typography.typ": (rubric-text, liturgical-dropcap)
#import "symbols.typ": (sym-V, sym-R)
#import "settings.typ": (settings, setting)

// Layout constants. The document gutter is a setting; these remain for callers
// who want a fixed value.
#let column-gutter = 10mm
#let column-gutter-narrow = 8mm
#let para-space = 0.65em

// =============================================================================
// FOUNDATIONS
// =============================================================================

/// Mark content as Latin. The font's localised forms are switched off: some
/// fonts (EB Garamond) print U as V in Latin capitals, which liturgical books
/// do not.
#let latin-lang(body) = text(lang: "la", features: (locl: 0), body)

/// Latin text: marked as Latin, and italic when the Latin style is italic.
#let latin-text(body, style: auto) = context {
  let italic = setting("latin-style", style) == "italic"
  latin-lang(text(..if italic { (style: "italic",) } else { (:) }, body))
}

/// Vernacular text: marked with the document's vernacular language.
#let vernacular-text(body) = context text(lang: settings.get().vernacular, body)

/// The two-column grid that every bilingual element is built on.
/// Cells alternate Latin, vernacular, Latin, vernacular... A `none` cell is
/// left empty. Only the language is applied here; styling is the caller's.
///
/// With the setting `languages: "latin"` or `"vernacular"`, only that
/// language's cells are set, one per row across the full width.
#let parallel(
  ..cells,
  gutter: auto,
  row-gutter: 0pt,
  align: left + top,
) = {
  let cells = cells.pos()
  assert(
    calc.even(cells.len()),
    message: "parallel: cells come in Latin/vernacular pairs, got " + str(cells.len()),
  )
  context {
    let s = settings.get()
    let mark(i, cell) = if calc.even(i) { latin-lang(cell) } else { text(lang: s.vernacular, cell) }
    if s.languages == "both" {
      grid(
        columns: (1fr, 1fr),
        column-gutter: setting("gutter", gutter),
        row-gutter: row-gutter,
        align: align,
        ..cells.enumerate().map(((i, cell)) => if cell == none { none } else { mark(i, cell) }),
      )
    } else {
      let keep = if s.languages == "latin" { 0 } else { 1 }
      grid(
        columns: 1fr,
        row-gutter: row-gutter,
        align: align,
        ..cells
          .enumerate()
          .filter(((i, cell)) => calc.rem(i, 2) == keep and cell != none)
          .map(((i, cell)) => mark(i, cell)),
      )
    }
  }
}

/// A marked line: symbol, space, text. `none` text gives an empty cell.
/// With the setting `hanging-indent` (on by default), wrapped lines align with
/// the text, not with the symbol.
#let marked(symbol, body) = if body == none { none } else {
  context {
    let line = [#symbol #h(0.3em) #body]
    if settings.get().hanging-indent {
      // The width of everything before the text, spaces included.
      let lead = measure([#symbol #h(0.3em) x]).width - measure[x].width
      // An explicit paragraph: since Typst 0.13, inline content in a block
      // or cell is not a paragraph, and `set par` would not reach it.
      par(hanging-indent: lead, line)
    } else { line }
  }
}

// =============================================================================
// BASE BILINGUAL LAYOUTS
// =============================================================================

/// Standard bilingual paragraph: Latin on left, vernacular on right.
/// font: none inherits the surrounding document font. Pass a stack to override.
#let bilingual(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
  font: none,
) = {
  let body = parallel(latin-text(latin, style: latin-style), english, gutter: gutter)
  if font == none { body } else { text(font: font, body) }
  v(para-space, weak: true)
}

/// Bilingual with drop capitals on both columns (prayer card style)
#let bilingual-dropcap(
  latin,
  english,
  gutter: auto,
  dropcap-colour: gold,
  font: none,
) = {
  parallel(
    liturgical-dropcap(latin, font: font, colour: dropcap-colour),
    liturgical-dropcap(english, font: font, colour: dropcap-colour),
    gutter: gutter,
  )
  v(para-space, weak: true)
}

/// Bilingual with drop capital on Latin column only (missal style).
/// The drop capital needs the bare text, so the Latin style is applied around it.
#let bilingual-dropcap-latin(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
  dropcap-colour: rubric-red,
  font: none,
) = {
  parallel(
    context {
      let italic = setting("latin-style", latin-style) == "italic"
      text(..if italic { (style: "italic",) } else { (:) }, liturgical-dropcap(
        latin,
        font: font,
        colour: dropcap-colour,
      ))
    },
    english,
    gutter: gutter,
  )
  v(para-space, weak: true)
}

/// Bilingual rubric (centred, red italic in both columns)
#let bilingual-rubric(
  latin,
  english,
  gutter: auto,
) = {
  v(para-space, weak: true)
  parallel(rubric-text(latin), rubric-text(english), gutter: gutter, align: center)
  v(para-space, weak: true)
}

// =============================================================================
// VERSICLE AND RESPONSE
// =============================================================================
// Responses are bold. Use `dialogue` for a versicle with its response: it keeps
// the pair on one page. `celebrant` and `people` are for lines that stand alone.

/// Celebrant/Versicle line (℣ symbol)
#let celebrant(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
) = {
  v(para-space, weak: true)
  parallel(
    marked(sym-V, if latin != none { latin-text(latin, style: latin-style) }),
    marked(sym-V, english),
    gutter: gutter,
  )
}

/// People/Response line (℟ symbol, bold text)
#let people(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
) = {
  parallel(
    marked(sym-R, if latin != none { text(weight: "bold", latin-text(latin, style: latin-style)) }),
    marked(sym-R, if english != none { text(weight: "bold", english) }),
    gutter: gutter,
  )
  v(para-space, weak: true)
}

/// Dialogue: versicle + response together (prevents page break between)
#let dialogue(
  v-latin,
  v-english,
  r-latin,
  r-english,
  gutter: auto,
  latin-style: auto,
) = {
  v(para-space, weak: true)
  block(breakable: false, parallel(
    marked(sym-V, if v-latin != none { latin-text(v-latin, style: latin-style) }),
    marked(sym-V, v-english),
    marked(sym-R, if r-latin != none { text(weight: "bold", latin-text(r-latin, style: latin-style)) }),
    marked(sym-R, if r-english != none { text(weight: "bold", r-english) }),
    gutter: gutter,
    row-gutter: 6pt,
  ))
  v(para-space, weak: true)
}

/// Single-language dialogue (centred, 70% width). The language is the
/// surrounding one; wrap it in `latin-text` for Latin.
#let dialogue-single(
  versicle,
  response,
) = {
  v(6pt, weak: true)
  block(breakable: false)[
    #align(center)[
      #block(width: 70%)[
        #align(left)[
          #sym-V #h(0.3em) #versicle \
          #sym-R #h(0.3em) #text(weight: "bold", response)
        ]
      ]
    ]
  ]
  v(6pt, weak: true)
}
