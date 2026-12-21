// Imposition and enlargement of the fixture booklet.
// First: typst compile --root .. tests/fixtures/booklet.typ tests/fixtures/booklet.pdf
// Then:  typst compile --root .. tests/print.typ out.pdf   (from lib/)
// ci/build.sh checks the result: 4 spreads of 296 x 210mm, then 6 A4 pages.

#import "../lib.typ": *

#let pdf = read("fixtures/booklet.pdf", encoding: none)

// Six pages pad to eight: four sheet sides, (8,1) (2,7) (6,3) (4,5).
#impose(pdf, pages: 6)
// The page count is read from the PDF when it is not given.
#enlarge(pdf)

#assert.eq(paper-sizes.a5, (148mm, 210mm))
