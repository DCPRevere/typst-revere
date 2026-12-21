// Smoke test: the booklet-setup document wrapper.
// Build: typst compile --root .. booklet.typ -f pdf /dev/null

#import "../lib.typ": *

#show: booklet-setup.with(
  title: "Smoke Test",
  running-head: "Smoke",
  author: "Revere",
  keywords: ("liturgy",),
  vernacular: "en",
  latin-style: "italic",
  header-from: 2,
)

// The wrapper's settings reach the bilingual elements.
#context assert.eq(settings.get().latin-style, "italic")

#title-page(
  "Ioannes Faber", "Maria Sartor",
  "1 Ianuarii 2027", "Ecclesia Sanctæ Mariæ", "Cantabrigia",
)

#pagebreak()

#participants-list((
  (title: "Officiant", members: "Fr John Smith OP"),
  (title: "Servers", members: ("Peter Brown", "Andrew Green")),
))

#pagebreak()

#liturgical-heading(1, "Ordinarium")

#gospel(
  "Sequéntia sancti Evangélii secúndum Ioánnem.",
  "The continuation of the holy Gospel according to John.",
  [In princípio erat Verbum, et Verbum erat apud Deum, et Deus erat Verbum.],
  [In the beginning was the Word, and the Word was with God, and the Word was God.],
)

#collect(
  [Deus, qui humánæ substántiæ dignitátem mirabíliter condidísti.],
  [O God, who didst wondrously create the dignity of human nature.],
  conclusion: "long",
)

#title-page(
  "Ioannes", none,
  "1 Ianuarii 2027", "Ecclesia Sanctæ Mariæ", "Cantabrigia",
  lead: "The Baptism of",
)

#colophon()

#back-cover()

// The back cover pads the booklet to a multiple of four pages.
#context assert.eq(calc.rem(counter(page).final().first(), 4), 0)
#assert.eq(booklet-page.paper, "a5")
