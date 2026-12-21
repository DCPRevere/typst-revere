// Scores
//
// The library ships no music and runs no engraver. Engrave the score with
// Gregorio, LilyPond or anything else, export it as SVG, PDF or PNG, and pass
// the image in. The library sets it: at the right width, never split across a
// page, kept with its label, with an optional translation and source line.
//
// ```typst
// #score(image("introit.svg"), label: [Introitus], reference: [Ps. 32:1])
// #score(image("dies-irae-1.svg"), image("dies-irae-2.svg"), label: [Sequentia])
// ```
//
// Describe the score in the image's `alt:`, for readers who cannot see it. A
// document compiled as PDF/UA-1 is refused without one:
// `image("introit.svg", alt: "Introit in mode VII, square notation")`.
//
// Pass `image(...)` from the document, not a path: a path given to the library
// would be resolved relative to the library's own files.

#import "colours.typ": rubric-red
#import "typography.typ": sizes
#import "bilingual.typ": parallel, para-space
#import "settings.typ": settings

/// Set one or more score images, one after another.
///
/// - `..pages`: the images, in order. Each is kept whole; a long piece may run
///   over several pages of the document, one image at a time.
/// - `label`: a red small-capitals label above, such as `[Introitus · VII]`.
/// - `reference`: an italic reference beside the label, such as `[Ps. 32:1]`.
/// - `translation`: vernacular text set after the score.
/// - `beside`: set the score in the Latin column and the translation beside it,
///   instead of the score across the full width with the translation below.
///
///   In single-language mode the music is always set, across the full width:
///   "vernacular" keeps the translation, below the score; "latin" omits it.
/// - `source`: a small source or licence line, supplied by the document.
/// - `width`: the width of each image, relative to its column.
#let score(
  ..pages,
  label: none,
  reference: none,
  translation: none,
  beside: false,
  source: none,
  width: 100%,
  colour: rubric-red,
) = {
  let pages = pages.pos()
  assert(pages.len() > 0, message: "score: give at least one image")
  assert(
    not beside or translation != none,
    message: "score: beside: true needs a translation to set beside the score",
  )

  let fit(page) = {
    set image(width: width)
    align(center, page)
  }
  let header = if label != none or reference != none {
    block(width: 100%, sticky: true, below: 4pt)[
      #if label != none { text(fill: colour, smallcaps(label)) }
      #if label != none and reference != none { h(0.5em) }
      #if reference != none { text(size: sizes.reference, style: "italic", reference) }
    ]
  }
  let source-line = if source != none {
    align(right, text(size: sizes.reference, style: "italic", source))
  }

  v(para-space, weak: true)
  context {
    let mode = settings.get().languages
    let translation = if mode == "latin" { none } else { translation }
    if beside and mode == "both" {
      // One unit: label, score and translation side by side.
      block(breakable: false, {
        header
        parallel(pages.map(fit).join(v(4pt)), text(style: "italic", translation))
        source-line
      })
    } else {
      header
      for (i, page) in pages.enumerate() {
        if i > 0 { v(4pt, weak: true) }
        // The last image is kept with what follows it.
        let last = i == pages.len() - 1
        block(width: 100%, breakable: false, sticky: last and (translation != none or source != none), fit(page))
      }
      if translation != none {
        v(4pt, weak: true)
        block(width: 100%, breakable: false, text(style: "italic", translation))
      }
      source-line
    }
  }
  v(para-space, weak: true)
}
