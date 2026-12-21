// Single sheet template - A4 devotional pages
// For individual prayers, hymns, or devotional content

#import "../colours.typ": (black, rubric-red)
#import "../typography.typ": (font-libertinus, leading-body)
#import "../symbols.typ": (sym-cross)
#import "../typography.typ": (styled-heading)
#import "../settings.typ": (configure-document)
#import "print.typ": (print-page)

// =============================================================================
// PAGE CONFIGURATION
// =============================================================================

/// Default page settings for A4 devotional sheet
#let sheet-page = (
  paper: "a4",
  margin: (
    top: 25mm,
    bottom: 20mm,
    left: 25mm,
    right: 25mm,
  ),
)

/// Minimal margin sheet for dense content
#let sheet-page-compact = (
  paper: "a4",
  margin: (
    top: 20mm,
    bottom: 16mm,
    left: 20mm,
    right: 20mm,
  ),
)

// =============================================================================
// DOCUMENT SETUP
// =============================================================================

/// Document wrapper for devotional sheets.
/// `vernacular`, `latin-style` and `gutter` set the document defaults; see
/// settings.typ. `margins` is a dictionary of `page` arguments with `paper` and
/// `margin`, such as `sheet-page`. For `bleed` and `crop-marks` see print.typ.
#let devotional-sheet(
  title: none,
  author: (),
  keywords: (),
  font: font-libertinus,
  size: 12pt,
  margins: sheet-page,
  vernacular: "en",
  latin-style: "normal",
  gutter: 10mm,
  languages: "both",
  bleed: 0mm,
  crop-marks: false,
  body,
) = {
  let title = if title == "" { none } else { title }
  set document(title: title, author: author, keywords: keywords)
  let page-args = sheet-page + margins
  let (paper, margin) = (page-args.remove("paper"), page-args.remove("margin"))
  set page(..page-args, ..print-page(paper, margin, bleed: bleed, crop-marks: crop-marks))
  set text(font: font, size: size, fill: black, lang: vernacular)
  set par(justify: false, leading: leading-body)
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

// =============================================================================
// SHEET ELEMENTS
// =============================================================================

/// Sheet title with optional subtitle. A real heading, so it is bookmarked.
#let sheet-title(
  title,
  subtitle: none,
  accent-colour: rubric-red,
  level: 1,
) = {
  styled-heading(level, title, body => align(center)[
    #text(size: 14pt, weight: "bold", fill: accent-colour)[#smallcaps(body)]
    #if subtitle != none {
      v(4pt)
      text(size: 11pt, style: "italic")[#subtitle]
    }
  ], above: 0pt, below: 12pt)
}

/// Bilingual sheet title. The English is the bookmark.
#let sheet-title-bilingual(
  latin,
  english,
  accent-colour: rubric-red,
  level: 1,
) = {
  styled-heading(level, english, body => align(center)[
    #text(size: 14pt, weight: "bold", fill: accent-colour, lang: "la", features: (locl: 0))[#smallcaps(latin)]
    #v(2pt)
    #text(size: 11pt, style: "italic")[#body]
  ], above: 0pt, below: 12pt)
}

/// Decorative divider
#let divider(
  width: 30%,
  colour: rubric-red,
) = {
  v(8pt)
  align(center)[
    #line(length: width, stroke: (paint: colour, thickness: 0.5pt))
  ]
  v(8pt)
}

/// Cross divider
#let cross-divider(
  colour: rubric-red,
) = {
  v(8pt)
  align(center)[
    #text(size: 12pt, fill: colour)[#sym-cross(colour: colour)]
  ]
  v(8pt)
}

// =============================================================================
// HYMN LAYOUT
// =============================================================================

/// Hymn title with author. A real heading, so it is bookmarked.
#let hymn-title(
  title,
  author: none,
  level: 2,
) = {
  styled-heading(level, title, body => align(center)[
    #text(size: 14pt, weight: "bold")[#smallcaps(body)]
    #if author != none {
      v(4pt)
      text(size: 9pt, style: "italic")[#author]
    }
  ], above: 0pt, below: 12pt)
}

/// Numbered verse
#let verse(
  number,
  ..lines,
) = {
  grid(
    columns: (1.5em, 1fr),
    gutter: 0.5em,
    text(style: "italic", size: 9pt)[#number],
    lines.pos().join(linebreak()),
  )
  v(8pt)
}

/// Two-column hymn layout
#let hymn-columns(
  left-verses,
  right-verses,
  gutter: 12mm,
) = {
  grid(
    columns: (1fr, 1fr),
    column-gutter: gutter,
    align: top,
    left-verses,
    right-verses,
  )
}
