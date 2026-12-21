// Smoke test: the devotional-sheet document wrapper and both page presets.
// Build: typst compile --root .. sheet.typ -f pdf /dev/null

#import "../lib.typ": *

#show: devotional-sheet.with(
  title: "Smoke Test",
  margins: sheet-page-compact,
  vernacular: "fr",
  latin-style: "italic",
)

#context assert.eq(settings.get().vernacular, "fr")

#sheet-title-bilingual("Anima Christi", "Soul of Christ")

#divider()

#bilingual(
  [Anima Christi, sanctífica me. Corpus Christi, salva me.],
  [Soul of Christ, sanctify me. Body of Christ, save me.],
)

#cross-divider()

#hymn-title("Adoro Te Devote", author: "S. Thomas Aquinas")

#hymn-columns(
  verse[1][Adóro te devóte, latens Déitas,][Quæ sub his figúris vere látitas:],
  verse[2][Visus, tactus, gustus in te fállitur,][Sed audítu solo tuto créditur.],
)

#assert.eq(sheet-page.paper, "a4")
#assert.eq(sheet-page-compact.paper, "a4")
