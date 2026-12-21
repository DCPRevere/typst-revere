// Smoke test: the prayer-cards document wrapper and card-page geometry.
// A document may apply only one wrapper, so each has its own file here.
// Build: typst compile --root .. card.typ -f pdf /dev/null

#import "../lib.typ": *

#show: prayer-cards.with(title: "Smoke Test", author: "Revere", size: sizes.card-body)

#card-face(
  latin-title: "Oratio Brevis",
  english-title: "A Short Prayer",
)[
  #section-heading("Ad Patrem", "To the Father")
  #bilingual-dropcap(
    [Pater noster, qui es in cælis, sanctificétur nomen tuum.],
    [Our Father, who art in heaven, hallowed be Thy name.],
  )
  #amen()
]

// card-page is the geometry card-face applies; assert it is what we expect.
#assert.eq(card-page.paper, "a4")
