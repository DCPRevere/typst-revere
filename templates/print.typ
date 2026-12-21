// Print production: bleed and crop marks, printer's spreads (imposition), and
// large-print editions.
//
// Spreads and large print work on a finished PDF. Build the document, then
// build a second, one-line document that reads it:
//
// ```typst
// #import "../../lib/lib.typ": *
// #impose(read("baptism.pdf", encoding: none))
// ```

/// Trim sizes of the papers the templates use, as (width, height).
#let paper-sizes = (
  a3: (297mm, 420mm),
  a4: (210mm, 297mm),
  a5: (148mm, 210mm),
  a6: (105mm, 148mm),
  a7: (74mm, 105mm),
)

/// The trim size of `paper`: a key of `paper-sizes`, or (width, height).
#let trim-size(paper) = {
  if type(paper) == str {
    assert(
      paper in paper-sizes,
      message: "trim-size: unknown paper " + repr(paper) + "; expected one of " + repr(paper-sizes.keys())
        + ", or (width, height)",
    )
    paper-sizes.at(paper)
  } else {
    assert(
      type(paper) == array and paper.len() == 2,
      message: "trim-size: paper is a name such as \"a5\", or (width, height)",
    )
    paper
  }
}

// Crop marks sit in the slug, outside the bleed, so they never print on the
// finished piece.
#let slug = 8mm
#let mark-length = 5mm

/// Crop marks at the four corners of the trim, for `page(foreground:)`.
#let crop-marks-for(width, height, bleed) = {
  let off = bleed + slug
  let s = (paint: black, thickness: 0.25pt)
  let marks = ()
  for x in (off, off + width) {
    for y in (off, off + height) {
      // Horizontal mark, pointing away from the trim.
      let hx = if x == off { off - bleed - mark-length } else { x + bleed }
      marks.push(place(top + left, line(start: (hx, y), end: (hx + mark-length, y), stroke: s)))
      // Vertical mark.
      let vy = if y == off { off - bleed - mark-length } else { y + bleed }
      marks.push(place(top + left, line(start: (x, vy), end: (x, vy + mark-length), stroke: s)))
    }
  }
  marks.join()
}

/// Page arguments for a trim size with bleed and crop marks.
///
/// The page grows by the bleed on every side, and by a slug for the marks when
/// `crop-marks` is true. The margins grow by the same amount, so the type area
/// does not move, and the running head and page number keep their distance from
/// it. Anything set to the page edge (a page `fill`) runs into the
/// bleed. Typst does not write a PDF TrimBox; the crop marks show the trim.
#let print-page(paper, margin, bleed: 0mm, crop-marks: false) = {
  let (w, h) = trim-size(paper)
  let off = bleed + if crop-marks { slug } else { 0mm }
  let grow(m) = if type(m) == dictionary {
    m.keys().map(k => (k, m.at(k) + off)).to-dict()
  } else { m + off }
  let args = (width: w + 2 * off, height: h + 2 * off, margin: grow(margin))
  if off > 0mm {
    // Typst places the header and footer at 30% of the margin. Hold them to 30%
    // of the margin as it was, or they drift outwards as the margin grows.
    let side(name) = if type(margin) == dictionary {
      margin.at(name, default: margin.at("y", default: margin.at("rest", default: none)))
    } else { margin }
    for (key, name) in (("header-ascent", "top"), ("footer-descent", "bottom")) {
      let m = side(name)
      if m != none { args.insert(key, 30% * m) }
    }
  }
  if crop-marks { args.insert("foreground", crop-marks-for(w, h, bleed)) }
  args
}

/// The page count a PDF states, or none if it cannot be read. A PDF from Typst
/// opens with its page tree; other programs may put it elsewhere or compress it.
#let stated-pages(pdf) = {
  let head = array(pdf.slice(0, calc.min(pdf.len(), 2048)))
  let ascii = str(bytes(head.map(b => if b > 127 { 63 } else { b })))
  let found = ascii.match(regex("/Type\\s*/Pages\\s*/Count\\s+(\\d+)"))
  if found == none { none } else { int(found.captures.first()) }
}

/// The page count to use: the one the PDF states, checked against the one given.
#let count-pages(name, pdf, pages) = {
  assert(type(pdf) == bytes, message: name + ": pass the PDF as bytes: read(\"x.pdf\", encoding: none)")
  let stated = stated-pages(pdf)
  if pages == auto {
    assert(stated != none, message: name + ": this PDF does not state its page count; give it, as pages: 16")
    return stated
  }
  assert(type(pages) == int and pages >= 1, message: name + ": pages must be a whole number, such as pages: 16")
  assert(
    stated == none or stated == pages,
    message: name + ": the PDF has " + str(stated) + " pages, not " + str(pages),
  )
  pages
}

/// Saddle-stitch imposition: two pages side by side on each sheet side, in
/// the order that makes a booklet when the sheets are printed double-sided
/// (flip on the short edge), folded and stapled.
///
/// - `pdf`: the finished booklet, as bytes: `read("x.pdf", encoding: none)`.
/// - `pages`: its page count. Read from the PDF when Typst made it; otherwise
///   give it. Padded with blank pages to a multiple of four.
/// - `paper`: the booklet's trim size; each sheet is twice its width.
#let impose(pdf, pages: auto, paper: "a5") = {
  let pages = count-pages("impose", pdf, pages)
  let (w, h) = trim-size(paper)
  let n = pages + calc.rem(4 - calc.rem(pages, 4), 4)
  let cell(p) = if p <= pages { image(pdf, page: p, width: w, height: h) } else { box(width: w, height: h) }
  for s in range(calc.quo(n, 4)) {
    for (left, right) in ((n - 2 * s, 1 + 2 * s), (2 + 2 * s, n - 1 - 2 * s)) {
      page(width: 2 * w, height: h, margin: 0pt, header: none, footer: none, background: none,
        grid(columns: (w, w), cell(left), cell(right)))
    }
  }
}

/// A large-print edition: each page of a finished document enlarged onto a
/// bigger paper, with the pagination unchanged. A5 to A4 enlarges by 141%, so
/// 9pt text prints at 12.7pt.
///
/// - `pdf`: the finished document, as bytes.
/// - `pages`: its page count. Read from the PDF when Typst made it; otherwise
///   give it.
/// - `paper`: the paper to enlarge onto.
#let enlarge(pdf, pages: auto, paper: "a4") = {
  let pages = count-pages("enlarge", pdf, pages)
  let (w, h) = trim-size(paper)
  for p in range(1, pages + 1) {
    page(width: w, height: h, margin: 0pt, header: none, footer: none, background: none,
      align(center + horizon, image(pdf, page: p, width: w, height: h, fit: "contain")))
  }
}
