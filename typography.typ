// Typography definitions for liturgical documents

#import "@preview/droplet:0.3.1": dropcap
#import "colours.typ": gold, rubric-red, black
#import "settings.typ": (settings, setting)

// Font stacks
#let font-garamond = ("EB Garamond", "Noto Serif")
#let font-libertinus = ("Libertinus Serif", "Noto Serif")

// Size scales
#let sizes = (
  body: 10.5pt,
  // For dense prayer cards: pass `size: sizes.card-body` to `prayer-cards`.
  card-body: 9.5pt,
  body-small: 9pt,
  rubric: 9pt,
  rubric-small: 8pt,
  title: 16pt,
  heading-1: 14pt,
  heading-2: 12pt,
  heading-3: 11pt,
  heading-4: 10pt,
  reference: 8pt,
  footer: 8pt,
)

// Standard leading
#let leading-body = 0.65em

/// Apply a font only when one is given. `none` inherits the document font,
/// so a Garamond document stays Garamond.
#let with-font(font, body) = if font == none { body } else { text(font: font, body) }

// =============================================================================
// TEXT FUNCTIONS
// =============================================================================
// `font: none` inherits the surrounding font. Pass a stack to override.

/// Body text with configurable font and colour
#let body-text(
  content,
  font: none,
  size: sizes.body,
  colour: black,
) = with-font(font, text(size: size, fill: colour, content))

/// Rubric text (liturgical instructions) - red italic
#let rubric-text(
  content,
  font: none,
  size: sizes.rubric,
  colour: rubric-red,
) = with-font(font, text(size: size, style: "italic", fill: colour, content))

/// Title text - gold smallcaps with tracking
#let title-text(
  content,
  font: none,
  size: sizes.title,
  colour: gold,
  tracking: 0.08em,
) = with-font(font, text(size: size, fill: colour, tracking: tracking, smallcaps(content)))

/// Subtitle text - smaller, less tracking
#let subtitle-text(
  content,
  font: none,
  size: 11pt,
  colour: gold,
  tracking: 0.03em,
) = with-font(font, text(size: size, fill: colour, tracking: tracking, content))

// =============================================================================
// DROP CAPITALS
// =============================================================================

/// Liturgical drop capital - configurable colour and font.
/// `font: none` inherits the document font.
#let liturgical-dropcap(
  body,
  height: 3,
  gap: 4pt,
  font: none,
  colour: gold,
) = {
  let font-args = if font == none { (:) } else { (font: font) }
  dropcap(
    height: height,
    gap: gap,
    hanging-indent: 0pt,
    overhang: 0pt,
    fill: colour,
    ..font-args,
    body,
  )
}

// =============================================================================
// HEADINGS
// =============================================================================
// Every heading here is a real Typst `heading`. That gives the PDF its
// bookmarks, makes a table of contents possible with `outline()`, and tags the
// structure for screen readers. Each is sticky, so it is never left alone at
// the foot of a page. The styling is applied by a show rule scoped to the one
// heading, so a document's own `= Heading` markup is left untouched.

/// Emit a real heading drawn by `draw`, a function of the heading body.
/// `above` and `below` are weak: they collapse against neighbouring space.
#let styled-heading(level, body, draw, above: 14pt, below: 4pt, outlined: true) = {
  // Explicit weak spacing, not the block's own: a preceding weak `v` would
  // otherwise override the block's `above`.
  v(above, weak: true)
  context {
    // Typst's heading applies its own bold and size to whatever a show rule
    // returns. Restore the surrounding text so `draw` starts from body text.
    let size = text.size
    show heading: set block(above: 0pt, below: 0pt, sticky: true)
    show heading: it => {
      set text(size: size, weight: "regular")
      block(width: 100%, draw(it.body))
    }
    heading(level: level, outlined: outlined, body)
  }
  v(below, weak: true)
}

/// Section heading with bilingual title (Latin left, English right).
/// The English title is the bookmark.
#let section-heading(
  latin,
  english,
  gutter: auto,
  font: none,
  colour: gold,
  level: 2,
  outlined: true,
) = {
  let style(body) = with-font(font, text(size: 11pt, fill: colour, tracking: 0.05em, smallcaps(body)))
  styled-heading(
    level,
    english,
    body => context {
      let mode = settings.get().languages
      if mode == "both" {
        grid(
          columns: (1fr, 1fr),
          column-gutter: setting("gutter", gutter),
          align: (center + top, center + top),
          text(lang: "la", features: (locl: 0), style(latin)),
          style(body),
        )
      } else if mode == "latin" {
        align(center, text(lang: "la", features: (locl: 0), style(latin)))
      } else {
        align(center, style(body))
      }
    },
    above: 8pt,
    below: 10pt,
    outlined: outlined,
  )
}

/// Liturgical heading with level support.
/// `level` is the heading's place in the document outline (1, 2, 3...).
/// `appearance` is how it is drawn (1-3); by default it follows the level.
/// Separate them to keep a regular outline without changing the look: for
/// example, a ceremony drawn small but placed directly under a part is
/// `liturgical-heading(2, [..], appearance: 3)`. PDF/UA requires the outline
/// to start at level 1 and never skip a level.
/// `reference` prints a small italic line under an appearance-3 heading, such
/// as a psalm number. It is not part of the bookmark.
#let liturgical-heading(
  level,
  content,
  appearance: auto,
  reference: none,
  font: none,
  outlined: true,
) = {
  assert(
    type(level) == int and level >= 1,
    message: "liturgical-heading: level must be a positive integer, got " + repr(level),
  )
  let look = if appearance == auto { calc.min(level, 3) } else { appearance }
  assert(look in (1, 2, 3), message: "liturgical-heading: appearance must be 1, 2 or 3")
  if look == 1 {
    styled-heading(level, content, body => align(
      center,
      with-font(font, text(size: sizes.heading-1, weight: "bold", upper(body))),
    ), above: 24pt, below: 8pt, outlined: outlined)
  } else if look == 2 {
    styled-heading(level, content, body => align(
      center,
      with-font(font, text(size: sizes.heading-2, weight: "bold", smallcaps(body))),
    ), above: 18pt, below: 6pt, outlined: outlined)
  } else {
    styled-heading(level, content, body => align(center, with-font(font)[
      #text(size: sizes.heading-3, smallcaps(body))
      #if reference != none {
        linebreak()
        text(size: sizes.reference, style: "italic", reference)
      }
    ]), above: 14pt, below: 4pt, outlined: outlined)
  }
}
