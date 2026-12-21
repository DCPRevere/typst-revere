// Fixture for tests/print.typ: a six-page A5 booklet, each page numbered large.
// Compiled to booklet.pdf before the test runs (see ci/build.sh).
#set page(paper: "a5")
#for i in range(1, 7) {
  align(center + horizon, text(size: 120pt)[#i])
  if i < 6 { pagebreak() }
}
