// Small card template - A6 by default
// For memorial cards and Mass cards: a front and a back, printed double-sided.
//
// The wording is the document's. The defaults below are the customary English
// forms, and every one can be replaced.

#import "../colours.typ": (black, rubric-red)
#import "../typography.typ": (font-libertinus, sizes, leading-body)
#import "../symbols.typ": (sym-cross)
#import "../settings.typ": (configure-document)
#import "print.typ": (print-page)

/// Document wrapper for a small card. Each `pagebreak()` starts the next side.
#let small-card-setup(
  title: none,
  author: (),
  paper: "a6",
  margin: 9mm,
  font: font-libertinus,
  size: 9pt,
  vernacular: "en",
  latin-style: "normal",
  gutter: 5mm,
  languages: "both",
  bleed: 0mm,
  crop-marks: false,
  body,
) = {
  set document(title: title, author: author)
  set page(..print-page(paper, margin, bleed: bleed, crop-marks: crop-marks), header: none, footer: none)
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

/// The front of a memorial card: a photograph, the request for prayers, the
/// name and the dates. The back is the document's: a prayer, set with any
/// element, after a `pagebreak()`.
///
/// - `photo`: `image(...)` from the document, with an `alt:` description, or none.
/// - `lead`: the line above the name.
/// - `dates`: content, such as `[Born 3 May 1931 · Died 2 February 2027]`.
/// - `closing`: the line at the foot.
#let memorial-card(
  name,
  dates: none,
  photo: none,
  photo-height: 45%,
  lead: [Of your charity pray for the repose of the soul of],
  closing: [Requiéscat in pace. Amen.],
  cross-colour: rubric-red,
) = {
  set align(center)
  set par(justify: false)
  if photo != none {
    block(height: photo-height, {
      set image(height: 100%, fit: "contain")
      photo
    })
    v(6pt)
  } else {
    v(1fr)
    text(size: 14pt, sym-cross(colour: cross-colour))
    v(8pt)
  }
  text(style: "italic", lead)
  v(6pt)
  text(size: 13pt, smallcaps(name))
  if dates != none {
    v(4pt)
    text(size: sizes.rubric, dates)
  }
  v(1fr)
  text(style: "italic", lang: "la", features: (locl: 0), closing)
}

/// A Mass card: notice that Mass will be offered for an intention.
/// Each line can be replaced; pass none to leave a line out.
#let mass-card(
  intention,
  requested-by: none,
  lead: [The Holy Sacrifice of the Mass will be offered for],
  request-lead: [at the request of],
  signature-lead: [Signed],
  date-lead: [Date],
  signature-lines: true,
  cross-colour: rubric-red,
) = {
  set align(center)
  set par(justify: false)
  v(1fr)
  text(size: 16pt, sym-cross(colour: cross-colour))
  v(10pt)
  text(style: "italic", lead)
  v(8pt)
  text(size: 13pt, smallcaps(intention))
  if requested-by != none {
    v(10pt)
    text(style: "italic", request-lead)
    v(4pt)
    text(size: 11pt, requested-by)
  }
  v(1fr)
  if signature-lines {
    set align(left)
    let field(label) = if label != none {
      grid(columns: (auto, 1fr), column-gutter: 4pt, align: bottom,
        text(size: sizes.rubric, label), line(length: 100%, stroke: 0.4pt))
      v(10pt)
    }
    field(signature-lead)
    field(date-lead)
  }
}
