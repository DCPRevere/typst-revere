// Smoke test: the small-card-setup document wrapper, with bleed and crop marks.
// Build: typst compile --root .. small-card.typ -f pdf /dev/null

#import "../lib.typ": *

#show: small-card-setup.with(title: "Smoke Test", bleed: 3mm, crop-marks: true)

#context assert.eq(settings.get().bleed, 3mm)

#memorial-card(
  "Ioannes Faber",
  dates: [Born 3 May 1931 · Died 2 February 2027],
)

#pagebreak()

#dialogue(..texts.requiem)

#pagebreak()

#mass-card([the repose of the soul of Ioannes Faber], requested-by: [Maria Faber])

// A6 with 3mm bleed and an 8mm slug each side.
#assert.eq(trim-size("a6"), (105mm, 148mm))
#let p = print-page("a6", 9mm, bleed: 3mm, crop-marks: true)
#assert.eq(p.width, 105mm + 22mm)
#assert.eq(p.margin, 20mm)
