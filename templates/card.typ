// Prayer card template - A4 format with decorative border
// For Domus Catholica style prayer cards

#import "../colours.typ": (gold, cream, black)
#import "../typography.typ": (font-libertinus, sizes, leading-body, title-text, subtitle-text)
#import "../symbols.typ": (sym-cross)
#import "../typography.typ": (styled-heading)
#import "../settings.typ": (configure-document, settings)
#import "print.typ": (print-page)

// =============================================================================
// PAGE CONFIGURATION
// =============================================================================

/// Default page settings for A4 prayer cards
#let card-page = (
  paper: "a4",
  margin: (
    top: 18mm,
    bottom: 16mm,
    left: 16mm,
    right: 16mm,
  ),
  fill: cream,
)

// =============================================================================
// DECORATIVE ELEMENTS
// =============================================================================

/// Simple border frame with gold stroke
#let border-frame(
  content,
  stroke-colour: gold,
  stroke-width: 1.5pt,
  inset: (top: 12pt, bottom: 12pt, left: 32pt, right: 32pt),
) = {
  block(
    width: 100%,
    height: 100%,
    stroke: (paint: stroke-colour, thickness: stroke-width),
    inset: inset,
    content
  )
}

/// Card header with cross and bilingual title.
/// The title is a level-1 heading; the English title is its bookmark.
#let card-header(
  latin-title,
  english-title,
  accent-colour: gold,
) = {
  styled-heading(1, english-title, english => align(center)[
    #text(size: 20pt, fill: accent-colour)[#sym-cross(colour: accent-colour)]
    #v(4pt)
    #text(lang: "la", features: (locl: 0), title-text(latin-title, colour: accent-colour))
    #v(0pt)
    #subtitle-text(english, colour: accent-colour)
    #v(10pt)
    #line(length: 40%, stroke: (paint: accent-colour, thickness: 0.5pt))
  ], above: 0pt, below: 0pt)
}

/// Card footer with decorative line and page number
#let card-footer(
  accent-colour: gold,
) = {
  align(center)[
    #v(1fr)
    #line(length: 20%, stroke: (paint: accent-colour, thickness: 0.5pt))
    #v(3pt)
    #text(size: 10pt, fill: accent-colour)[#sym-cross(colour: accent-colour)]
    #v(2pt)
    #context text(size: sizes.footer, fill: accent-colour)[— #counter(page).display() —]
  ]
}

// =============================================================================
// CARD TEMPLATES
// =============================================================================

/// Complete prayer card face with header, body, and footer
#let card-face(
  latin-title: "",
  english-title: "",
  accent-colour: gold,
  body,
) = context {
  let s = settings.get()
  let args = card-page + print-page(card-page.paper, card-page.margin, bleed: s.bleed, crop-marks: s.crop-marks)
  let _ = args.remove("paper")
  page(..args)[
    #border-frame(stroke-colour: accent-colour)[
      #card-header(latin-title, english-title, accent-colour: accent-colour)
      #v(1fr)
      #body
      #card-footer(accent-colour: accent-colour)
    ]
  ]
}

/// Document wrapper for prayer card sets.
/// `vernacular`, `latin-style` and `gutter` set the document defaults; see
/// settings.typ. Cards set their Latin upright by default.
#let prayer-cards(
  title: "Catholic Prayer Cards",
  author: (),
  keywords: (),
  font: font-libertinus,
  size: sizes.body,
  vernacular: "en",
  latin-style: "normal",
  gutter: 10mm,
  languages: "both",
  bleed: 0mm,
  crop-marks: false,
  body,
) = {
  // An empty string was the old default; treat it as no author.
  let author = if author == "" { () } else { author }
  set document(title: title, author: author, keywords: keywords)
  set text(font: font, size: size, fill: black, lang: vernacular)
  set par(justify: true, leading: leading-body)
  configure-document(
    vernacular: vernacular,
    latin-style: latin-style,
    gutter: gutter,
    languages: languages,
    bleed: bleed,
    crop-marks: crop-marks,
  )
  body
}
