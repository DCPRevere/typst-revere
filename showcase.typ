// Revere Publishing Library — Comprehensive Showcase
// This document demonstrates every element in the library
// Compile: typst compile showcase.typ showcase.pdf

#import "lib.typ": *

// =============================================================================
// TITLE PAGE
// =============================================================================

#set document(title: "Revere Library Showcase", author: "Revere Publishing")
#set text(font: font-garamond, size: 10pt)
#set page(paper: "a4", margin: 20mm)

#align(center)[
  #v(30%)
  #text(size: 24pt, fill: gold)[#sym-cross-gold]
  #v(12pt)
  #text(size: 18pt, weight: "bold")[#smallcaps("Revere Publishing")]
  #v(4pt)
  #text(size: 14pt)[Liturgical Typesetting Library]
  #v(24pt)
  #text(size: 11pt, style: "italic")[Comprehensive Element Showcase]
  #v(12pt)
  #text(size: 10pt)[Version 0.3.0]
]

#pagebreak()

// =============================================================================
// TABLE OF CONTENTS
// =============================================================================

// Every library heading is a real heading, so `outline` builds the contents
// and the PDF carries bookmarks.
#outline(title: [Contents], depth: 1)

#pagebreak()

// =============================================================================
// 1. COLOURS AND SYMBOLS
// =============================================================================

#liturgical-heading(1, "Colours and Symbols")

#instruction[The library provides a consistent colour palette and liturgical symbols with proper Unicode glyphs.]

#liturgical-heading(2, "Colour Palette")

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10mm,
  [
    #box(width: 12pt, height: 12pt, fill: gold) #h(4pt) *Gold* `#CFB53B` — Titles, drop caps \
    #box(width: 12pt, height: 12pt, fill: rubric-red) #h(4pt) *Rubric Red* `#9F1D35` — Rubrics, symbols \
  ],
  [
    #box(width: 12pt, height: 12pt, fill: black) #h(4pt) *Black* `#1a1a1a` — Body text \
    #box(width: 12pt, height: 12pt, fill: cream, stroke: 0.5pt) #h(4pt) *Cream* `#F4F2EA` — Background \
    #box(width: 12pt, height: 12pt, fill: white, stroke: 0.5pt) #h(4pt) *White* — Print mode \
  ],
)

#v(12pt)

#liturgical-heading(2, "Liturgical Symbols")

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10mm,
  [
    #sym-V #h(4pt) `sym-V` / `sym-versicle()` — Versicle \
    #sym-R #h(4pt) `sym-R` / `sym-response()` — Response \
  ],
  [
    #sym-cross-gold #h(4pt) `sym-cross(colour: gold)` — Maltese cross \
    #sym-dagger() #h(4pt) `sym-dagger()` — Latin cross \
  ],
)

#pagebreak()

// =============================================================================
// 2. TYPOGRAPHY
// =============================================================================

#liturgical-heading(1, "Typography")

#liturgical-heading(2, "Font Stacks")

#instruction[Two font stacks are provided, each with Noto Serif fallback for liturgical glyphs:]

- `font-garamond` — EB Garamond (prayer cards, formal documents)
- `font-libertinus` — Libertinus Serif (booklets, missals)

#liturgical-heading(2, "Text Functions")

*body-text:* #body-text[Standard body text in EB Garamond.]

*rubric-text:* #rubric-text[Liturgical instruction in red italic.]

*title-text:* #title-text[Preces Matutinae]

*subtitle-text:* #subtitle-text[Morning Prayers]

#liturgical-heading(2, "Drop Capitals")

#liturgical-dropcap[Pater noster, qui es in caelis, sanctificetur nomen tuum. Adveniat regnum tuum. Fiat voluntas tua, sicut in caelo et in terra.]

#v(8pt)

With red colour (missal style):

#liturgical-dropcap(colour: rubric-red)[Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus.]

#liturgical-heading(2, "Headings")

#liturgical-heading(1, "Level 1 Heading")
#liturgical-heading(2, "Level 2 Heading")
#liturgical-heading(3, "Level 3 Heading")
#liturgical-heading(3, "Level 3 with Reference", reference: "Ps. 50:3")

#section-heading("Sectio Latina", "English Section")

#pagebreak()

// =============================================================================
// 3. BILINGUAL LAYOUTS
// =============================================================================

#liturgical-heading(1, "Bilingual Layouts")

#instruction[All bilingual functions place Latin in the left column and English in the right. Both columns use identical typography, distinguished only by position.]

#liturgical-heading(2, "Standard Bilingual")

#bilingual(
  [Pater noster, qui es in caelis, sanctificetur nomen tuum. Adveniat regnum tuum. Fiat voluntas tua, sicut in caelo et in terra.],
  [Our Father, who art in heaven, hallowed be Thy name. Thy kingdom come. Thy will be done, on earth as it is in heaven.]
)

#liturgical-heading(2, "Bilingual with Drop Caps (Both Columns)")

#bilingual-dropcap(
  [Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus.],
  [Hail Mary, full of grace, the Lord is with thee. Blessed art thou amongst women, and blessed is the fruit of thy womb, Jesus.]
)

#liturgical-heading(2, "Bilingual with Drop Cap (Latin Only)")

#bilingual-dropcap-latin(
  [Gloria Patri, et Filio, et Spiritui Sancto. Sicut erat in principio, et nunc, et semper, et in saecula saeculorum. Amen.],
  [Glory be to the Father, and to the Son, and to the Holy Spirit. As it was in the beginning, is now, and ever shall be, world without end. Amen.]
)

#liturgical-heading(2, "Bilingual Rubric")

#bilingual-rubric(
  [Dicitur ter in die.],
  [Said three times daily.]
)

#pagebreak()

// =============================================================================
// 4. VERSICLES AND RESPONSES
// =============================================================================

#liturgical-heading(1, "Versicles and Responses")

#liturgical-heading(2, "Celebrant (Versicle)")

#celebrant(
  [Dóminus vobíscum.],
  [The Lord be with you.]
)

#liturgical-heading(2, "People (Response)")

#people(
  [Et cum spíritu tuo.],
  [And with thy spirit.]
)

#liturgical-heading(2, "Dialogue (Versicle + Response)")

#dialogue(
  [Orémus.], [Let us pray.],
  [Amen.], [Amen.]
)

#dialogue(
  [Dóminus vobíscum.], [The Lord be with you.],
  [Et cum spíritu tuo.], [And with thy spirit.]
)

#liturgical-heading(2, "Single-Language Dialogue")

#dialogue-single(
  [The Lord be with you.],
  [And with thy spirit.]
)

#liturgical-heading(2, "Speaker Functions")

#speaker("The Priest", [I absolve you from your sins in the name of the Father, and of the Son, and of the Holy Spirit.])

#speaker-bilingual("Sacerdos",
  [Ego te absólvo a peccátis tuis in nómine Patris, et Fílii, et Spíritus Sancti.],
  [I absolve you from your sins in the name of the Father, and of the Son, and of the Holy Spirit.]
)

#pagebreak()

// =============================================================================
// 5. RUBRICS AND INSTRUCTIONS
// =============================================================================

#liturgical-heading(1, "Rubrics and Instructions")

#liturgical-heading(2, "Rubric Block")

#rubric[The priest, standing at the altar, extends his hands and says the following prayer in a clear voice.]

#liturgical-heading(2, "Posture")

#posture([All kneel.])

#posture([All stand.])

#liturgical-heading(2, "Note")

#note[This prayer may be omitted on weekdays.]

#liturgical-heading(2, "Cross-Reference")

#crossref[See the Ordinary of the Mass, p. 12.]

#liturgical-heading(2, "Instruction")

#instruction[The following prayers are said by the priest at the foot of the altar before ascending to begin the Holy Sacrifice. The server responds on behalf of the people. These prayers date from the medieval period and were standardized by Pope Pius V in 1570.]

#pagebreak()

// =============================================================================
// 6. READINGS
// =============================================================================

#liturgical-heading(1, "Readings")

#liturgical-heading(2, "Epistle/Lesson")

#reading(
  [Léctio Epístolae beáti Pauli Apóstoli ad Romános.],
  [A reading from the Epistle of blessed Paul the Apostle to the Romans.],
  [Fratres: Scimus quóniam diligéntibus Deum ómnia cooperántur in bonum, iis qui secúndum propósitum vocáti sunt sancti.],
  [Brethren: We know that to them that love God, all things work together unto good, to such as, according to His purpose, are called to be saints.]
)

#liturgical-heading(2, "Gospel")

#gospel(
  [Sequéntia sancti Evangélii secúndum Ioánnem.],
  [A continuation of the holy Gospel according to John.],
  [In illo témpore: Dixit Iesus discípulis suis: Ego sum vitis vera, et Pater meus agrícola est.],
  [At that time: Jesus said to His disciples: I am the true vine, and my Father is the husbandman.]
)

#pagebreak()

// =============================================================================
// 7. MASS PARTS
// =============================================================================

#liturgical-heading(1, "Mass Parts")

#liturgical-heading(2, "Ordinary")

#ordinary("Kyrie",
  [Kýrie, eléison. Christe, eléison. Kýrie, eléison.],
  [Lord, have mercy. Christ, have mercy. Lord, have mercy.],
  posture-text: [All kneel.]
)

#liturgical-heading(2, "Ordinary with Drop Cap")

#ordinary-dropcap("Gloria",
  [Glória in excélsis Deo. Et in terra pax homínibus bonae voluntátis. Laudámus te. Benedícimus te. Adorámus te. Glorificámus te.],
  [Glory be to God on high. And on earth peace to men of good will. We praise Thee. We bless Thee. We adore Thee. We glorify Thee.],
  posture-text: [All stand.],
  rubric-text: [The choir intones the Gloria; all continue together.]
)

#liturgical-heading(2, "Chant")

#chant("Introit",
  [Gaudeámus omnes in Dómino, diem festum celebrántes sub honóre beátae Maríae Vírginis.],
  [Let us all rejoice in the Lord, celebrating a festival day in honour of the Blessed Virgin Mary.],
  reference: "Ps. 44:2",
  posture-text: [All stand.]
)

#liturgical-heading(2, "Alleluia")

#alleluia(
  [Veni, Sancte Spíritus, reple tuórum corda fidélium, et tui amóris in eis ignem accénde.],
  [Come, Holy Spirit, fill the hearts of Thy faithful, and kindle in them the fire of Thy love.],
  reference: "Sequentia"
)

#liturgical-heading(2, "Words of Institution")

#institution(
  "Hoc est enim Corpus meum.",
  "For this is My Body."
)

#institution(
  "Hic est enim Calix Sánguinis mei.",
  "For this is the Chalice of My Blood."
)

#liturgical-heading(2, "Music Reference")

#music-reference("Mass for Three Voices", "Antonio Lotti (1667–1740)")

#pagebreak()

// =============================================================================
// 8. PSALMS AND CANTICLES
// =============================================================================

#liturgical-heading(1, "Psalms and Canticles")

#liturgical-heading(2, "Antiphon")

#antiphon(
  [Miserére mei, Deus, \* secúndum magnam misericórdiam tuam.],
  [Have mercy on me, O God, \* according to Thy great mercy.]
)

#liturgical-heading(2, "Psalm Verses")

#psalm-verse(
  [Miserére mei, Deus, \* secúndum magnam misericórdiam tuam.],
  [Have mercy on me, O God, \* according to Thy great mercy.]
)

#psalm-verse(
  [Et secúndum multitúdinem miseratiónum tuárum, \* dele iniquitátem meam.],
  [And according to the multitude of Thy tender mercies, \* blot out my iniquity.]
)

#psalm-verse(
  [Amplius lava me ab iniquitáte mea, \* et a peccáto meo munda me.],
  [Wash me yet more from my iniquity, \* and cleanse me from my sin.]
)

#liturgical-heading(2, "Gloria Patri (Doxology)")

#gloria-patri()

#liturgical-heading(2, "Antiphon Repeated")

#antiphon(
  [Miserére mei, Deus, \* secúndum magnam misericórdiam tuam.],
  [Have mercy on me, O God, \* according to Thy great mercy.]
)

#pagebreak()

// =============================================================================
// 9. LITANIES
// =============================================================================

#liturgical-heading(1, "Litanies")

#instruction[Litanies consist of invocations with repeated responses. The `litany()` function formats each line with the response right-aligned.]

#litany(
  [Sancta María,], [Holy Mary,],
  [ora pro nobis.], [pray for us.]
)

#litany(
  [Sancta Dei Génetrix,], [Holy Mother of God,],
  [ora pro nobis.], [pray for us.]
)

#litany(
  [Sancta Virgo vírginum,], [Holy Virgin of virgins,],
  [ora pro nobis.], [pray for us.]
)

#litany(
  [Mater Christi,], [Mother of Christ,],
  [ora pro nobis.], [pray for us.]
)

#litany(
  [Mater divínae grátiae,], [Mother of divine grace,],
  [ora pro nobis.], [pray for us.]
)

#v(8pt)

#litany(
  [Ab omni malo,], [From all evil,],
  [líbera nos, Dómine.], [deliver us, O Lord.]
)

#litany(
  [Ab omni peccáto,], [From all sin,],
  [líbera nos, Dómine.], [deliver us, O Lord.]
)

#litany(
  [Ab ira tua,], [From Thy wrath,],
  [líbera nos, Dómine.], [deliver us, O Lord.]
)

#pagebreak()

// =============================================================================
// 10. PRAYERS AND ORATIONS
// =============================================================================

#liturgical-heading(1, "Prayers and Orations")

#liturgical-heading(2, "Collect with Short Conclusion")

#collect(
  [Omnípotens sempitérne Deus, qui gloriósissimae Vírginis Matris Maríae corpus et ánimam, ut dignum Fílii tui habitáculum éffici mererétur, Spíritu Sancto cooperánte, praeparásti.],
  [Almighty and everlasting God, who by the cooperation of the Holy Spirit didst prepare the body and soul of the glorious Virgin Mother Mary to become a worthy dwelling for Thy Son.],
  conclusion: "short"
)

#liturgical-heading(2, "Collect with Long Conclusion")

#collect(
  [Deus, qui corda fidélium Sancti Spíritus illustratióne docuísti: da nobis in eódem Spíritu recta sápere, et de eius semper consolatióne gaudére.],
  [O God, who didst teach the hearts of the faithful by the light of the Holy Ghost: grant us in the same Spirit to be truly wise, and ever to rejoice in His consolation.],
  // The Holy Ghost is named in the prayer, so the conclusion is "eiusdem".
  conclusion: "eiusdem"
)

#liturgical-heading(2, "Collect with the deprecated holy-spirit Conclusion")

#collect(
  [Deus, qui hodiérna die corda fidélium Sancti Spíritus illustratióne docuísti.],
  [O God, who on this day didst teach the hearts of the faithful by the light of the Holy Ghost.],
  conclusion: "holy-spirit"
)

#liturgical-heading(2, "Amen Block")

#bilingual(
  [Glória Patri, et Fílio, et Spirítui Sancto.],
  [Glory be to the Father, and to the Son, and to the Holy Spirit.]
)
#amen()

#pagebreak()

// =============================================================================
// 11. BLESSINGS
// =============================================================================

#liturgical-heading(1, "Blessings")

#liturgical-heading(2, "Blessing Formula")

#blessing(
  [Benedícat vos omnípotens Deus, Pater, et Fílius, et Spíritus Sanctus.],
  [May almighty God bless you, the Father, and the Son, and the Holy Spirit.]
)

#liturgical-heading(2, "Triple Invocation")

#triple-invocation(
  [Sanctus Deus,], [Holy God,],
  [Sanctus Fortis,], [Holy Mighty One,],
  [Sanctus Immortális, miserére nobis.], [Holy Immortal One, have mercy on us.]
)

#pagebreak()

// =============================================================================
// 12. ANNOTATIONS
// =============================================================================

#liturgical-heading(1, "Annotations and Markers")

#liturgical-heading(2, "Scripture Citation")

#scripture-ref("Rom.", "8", "28") — formatted biblical reference

#v(8pt)

Inline usage: The Epistle is taken from #scripture-ref("1 Cor.", "13", "1–13").

#liturgical-heading(2, "Seasonal Marker")

#seasonal("Tempore Paschali / Eastertide")

#seasonal("In Quadragesima / In Lent")

#liturgical-heading(2, "Indulgence Note")

#indulgence[Indulgentia 300 dierum. / An indulgence of 300 days.]

#liturgical-heading(2, "Imprimatur")

#imprimatur(
  "John Cardinal Smith",
  "Archbishop of Westminster",
  "15 August 2025"
)

#pagebreak()

// =============================================================================
// 13. TEMPLATES
// =============================================================================

#liturgical-heading(1, "Templates")

#instruction[The library provides three document templates for different use cases. Each is demonstrated on the following pages.]

#liturgical-heading(2, "Available Templates")

*Card Template* (`templates/card.typ`)
- A4 format with decorative gold border
- For prayer cards, holy cards, devotional cards
- Functions: `card-face`, `prayer-cards`, `border-frame`

*Booklet Template* (`templates/booklet.typ`)
- A5 saddle-stitch format
- For missals, orders of service, devotional booklets
- Functions: `booklet-setup`, `title-page`, `participants-list`, `back-cover`

*Sheet Template* (`templates/sheet.typ`)
- A4 single-page format
- For hymn sheets, individual prayers, devotional pages
- Functions: `devotional-sheet`, `sheet-title`, `hymn-title`, `verse`

#pagebreak()

// =============================================================================
// CARD TEMPLATE DEMO
// =============================================================================

#card-face(
  latin-title: "Actus Contritionis",
  english-title: "Act of Contrition",
)[
  #section-heading("Oratio", "Prayer")

  #bilingual-dropcap(
    [Deus meus, ex toto corde pǽnitet me ómnium meórum peccatórum, eáque detéstor, quia peccándo, non solum pœnas a Te iuste statútas proméritus sum, sed præsértim quia offéndi Te, summum bonum, ac dignum qui super ómnia diligáris.],
    [O my God, I am heartily sorry for having offended Thee, and I detest all my sins because of Thy just punishments, but most of all because they offend Thee, my God, who art all good and deserving of all my love.]
  )

  #bilingual(
    [Ideo fírmiter propóno, adiuvánte grátia Tua, de cétero me non peccatúrum peccandíque occasiónes próximas fugitúrum.],
    [I firmly resolve, with the help of Thy grace, to sin no more and to avoid the near occasions of sin.]
  )

  #amen()

  #indulgence[Indulgentia plenaria, suetis condicionibus.]
]

#pagebreak()

// =============================================================================
// SHEET TEMPLATE DEMO
// =============================================================================

#set page(paper: "a4", margin: 25mm, fill: white)

#sheet-title-bilingual("Salve Regina", "Hail Holy Queen")

#divider()

#bilingual-dropcap(
  [Salve, Regína, Mater misericórdiæ, vita, dulcédo, et spes nostra, salve. Ad te clamámus, éxsules fílii Hevæ. Ad te suspirámus, geméntes et flentes in hac lacrimárum valle.],
  [Hail, holy Queen, Mother of mercy, our life, our sweetness and our hope. To thee do we cry, poor banished children of Eve. To thee do we send up our sighs, mourning and weeping in this valley of tears.]
)

#bilingual(
  [Eia ergo, Advocáta nostra, illos tuos misericórdes óculos ad nos convérte. Et Iesum, benedíctum fructum ventris tui, nobis post hoc exsílium osténde. O clemens, o pia, o dulcis Virgo María.],
  [Turn then, most gracious Advocate, thine eyes of mercy toward us. And after this our exile, show unto us the blessed fruit of thy womb, Jesus. O clement, O loving, O sweet Virgin Mary.]
)

#dialogue(
  [Ora pro nobis, sancta Dei Génetrix.], [Pray for us, O holy Mother of God.],
  [Ut digni efficiámur promissiónibus Christi.], [That we may be made worthy of the promises of Christ.]
)

#cross-divider()

#seasonal("A Completorio usque ad Nonam / From Compline until None")

#colophon(include-deo-gratias: false)

#pagebreak()

// =============================================================================
// BOOKLET TEMPLATE COMPONENTS
// =============================================================================
// booklet-setup and devotional-sheet are whole-document wrappers, so a single
// showcase cannot apply them. Their components are called here instead, so that
// every exported function is exercised by a compile of this file.

#liturgical-heading(1, "Booklet Components")

#instruction[
  From `templates/booklet.typ`. The page geometry is `booklet-page`:
  #raw(repr(booklet-page.margin)).
]

#instruction[
  `title-page` and `ceremony-title-page` each call `set page`, so they cannot be
  nested in a layout container. Each is shown on a page of its own.
]

#pagebreak()

// A content block scopes the set-page rule without making it a container.
#[
  #title-page(
    "Ioannes Faber", "Maria Sartor",
    "1 Ianuarii 2027", "Ecclesia Sanctæ Mariæ", "Cantabrigia",
  )
]

#pagebreak()

#[
  #ceremony-title-page(
    "Missa Pro Defunctis",
    "2 Novembris 2027", "Ecclesia Sanctæ Mariæ", "Cantabrigia",
    subtitle: "Commemoratio Omnium Fidelium Defunctorum",
  )
]

#pagebreak()

#liturgical-heading(3, "participants-list")

#participants-list((
  (title: "Officiant", members: "Fr John Smith OP"),
  (title: "Servers", members: ("Peter Brown", "Andrew Green")),
  (title: "Musicians", members: "The Schola"),
))

#pagebreak()

// =============================================================================
// SHEET TEMPLATE COMPONENTS
// =============================================================================

#liturgical-heading(1, "Sheet Components")

#instruction[
  From `templates/sheet.typ`. Page presets: `sheet-page`
  (#raw(repr(sheet-page.margin.top))) and `sheet-page-compact`
  (#raw(repr(sheet-page-compact.margin.top))).
]

#liturgical-heading(3, "sheet-title")

#sheet-title("Oratio Ante Missam", subtitle: "Prayer Before Mass")

#liturgical-heading(3, "hymn-title, verse and hymn-columns")

#hymn-title("Adoro Te Devote", author: "S. Thomas Aquinas")

#hymn-columns(
  {
    verse[1][Adóro te devóte, latens Déitas,][Quæ sub his figúris vere látitas:]
    verse[2][Visus, tactus, gustus in te fállitur,][Sed audítu solo tuto créditur.]
  },
  {
    verse[3][In cruce latébat sola Déitas,][At hic latet simul et humánitas:]
    verse[4][Plagas, sicut Thomas, non intúeor,][Deum tamen meum te confíteor.]
  },
)

// =============================================================================
// CARD COMPONENTS AND REMAINING EXPORTS
// =============================================================================

#liturgical-heading(1, "Card Components")

#liturgical-heading(3, "border-frame, card-header and card-footer")

#block(height: 260pt, width: 100%)[
  #border-frame(stroke-width: 1pt)[
    #card-header("Titulus Latinus", "English Title")
    #align(center)[#instruction[Card body sits here.]]
    #card-footer()
  ]
]

#pagebreak()

#liturgical-heading(1, "Remaining Exports")

#liturgical-heading(3, "Symbols, called directly")

#instruction[
  // sym-cross-red, sym-cross-gold, sym-V and sym-R are pre-coloured content,
  // not functions: they take no parentheses.
  #sym-versicle() versicle · #sym-response() response ·
  #sym-cross() cross · #sym-cross-red red cross ·
  #sym-cross-gold gold cross · #sym-dagger() dagger ·
  #sym-V #sym-R aliases \
  Symbol fonts: #raw(repr(font-symbol)) · cross fonts: #raw(repr(font-cross))
]

#liturgical-heading(3, "foil")

#instruction[#foil[This text is marked for foil stamping.]]

#liturgical-heading(3, "Palettes and metrics")

#instruction[
  `colours-card` accent #box(width: 8pt, height: 8pt, fill: colours-card.accent) ·
  `colours-missal` accent #box(width: 8pt, height: 8pt, fill: colours-missal.accent) ·
  `spot-gold` #box(width: 8pt, height: 8pt, fill: spot-gold) \
  `print-mode` = #raw(repr(print-mode)) ·
  `leading-body` = #raw(repr(leading-body)) ·
  `para-space` = #raw(repr(para-space)) \
  `column-gutter` = #raw(repr(column-gutter)) ·
  `column-gutter-narrow` = #raw(repr(column-gutter-narrow)) \
  `sizes.body` = #raw(repr(sizes.body)) ·
  `sizes.card-body` = #raw(repr(sizes.card-body)) ·
  `font-libertinus` = #raw(repr(font-libertinus))
]

#liturgical-heading(3, "Text helpers")

#instruction[
  #body-text[body-text] · #rubric-text[rubric-text] ·
  #title-text[title-text] · #subtitle-text[subtitle-text]
]

// =============================================================================
// SETTINGS, COMMON TEXTS AND CALENDAR
// =============================================================================

#pagebreak()

#liturgical-heading(1, "Settings and Common Texts")

#liturgical-heading(2, "Settings")

#instruction[
  `configure` sets the document defaults. Current settings:
  #context raw(repr(settings.get())).
  Below, the Latin style is switched to italic and back.
]

#configure(latin-style: "italic")
#bilingual([Latin in italic, from the setting.], [English, unchanged.])
#bilingual([Upright for this call only.], [An explicit value wins.], latin-style: "normal")
#configure(latin-style: "normal")

#liturgical-heading(3, "parallel, latin-text and vernacular-text")

#parallel(
  [Left: marked as Latin.], [Right: marked as the vernacular.],
  [#latin-text([Latin text, by setting.]) ], [#vernacular-text[Vernacular text.]],
)

#liturgical-heading(2, "Common Texts")

#for name in ("signum-crucis", "pater-noster", "ave-maria", "gloria-patri", "credo-apostolorum", "sub-tuum") {
  let prayer = dictionary(texts).at(name)
  liturgical-heading(3, prayer.title)
  bilingual-text(prayer)
}

#liturgical-heading(3, "Confiteor")
#bilingual-text(texts.confiteor())
#liturgical-heading(3, "Confiteor (said privately)")
#bilingual-text(texts.confiteor(to-priest: false))

#liturgical-heading(3, "Versicles and responses")
#dialogue(..texts.adiutorium)
#dialogue(..texts.dominus-vobiscum)
#celebrant(..texts.oremus)
#dialogue(..texts.domine-exaudi)
#dialogue(..texts.requiem)
#dialogue(..texts.benedicamus)

#liturgical-heading(3, texts.marian-antiphons.alma-redemptoris-mater.title)
#bilingual-text(texts.marian-antiphons.alma-redemptoris-mater)

#liturgical-heading(2, "Collect Conclusions")

#for (key, (latin, english)) in conclusions {
  liturgical-heading(3, raw(key))
  bilingual(latin, english)
}

#liturgical-heading(3, "imprimatur with nihil obstat")

#imprimatur(
  "Ioannes Episcopus",
  "Episcopus Cantabrigiensis",
  "Die 1 Ianuarii 2027",
  nihil-obstat: "Petrus Censor",
)

// =============================================================================
// PROPERS, RITES AND SCORES
// =============================================================================

#pagebreak()

#liturgical-heading(1, "Propers, Rites and Scores")

#configure(latin-style: "italic")

#liturgical-heading(2, "Propers")

#introit(
  [Gaudeámus omnes in Dómino, diem festum celebrántes…], [Let us all rejoice in the Lord, celebrating a festival day…],
  [Eructávit cor meum verbum bonum: dico ego ópera mea Regi.], [My heart hath uttered a good word: I speak my works to the King.],
  verse-reference: [Ps. 44:2],
)

#proper(
  "graduale",
  ([Christus factus est pro nobis obédiens usque ad mortem, mortem autem crucis.], [Christ became obedient for us unto death, even the death of the cross.]),
  ("V", [Propter quod et Deus exaltávit illum…], [For which cause God also hath exalted Him…]),
  reference: [Phil. 2:8-9],
)

#proper(([Antiphona], [Antiphon]), ([Custom label.], [A label of the document's own.]))

#liturgical-heading(3, "Collect with commemorations")

#collect([Oratio diei.], [The collect of the day.], conclusion: "long")
#commemorations(
  ([Commemoratio S. Ioannis], [Prima commemoratio.], [The first commemoration.]),
  ([Secunda commemoratio.], [The second commemoration.]),
  conclusion: "long",
)

#liturgical-heading(2, "The Passion")

#passion(
  ("chronista", [In illo témpore: Dixit Iesus discípulis suis:], [At that time: Jesus said to His disciples:]),
  ("christus", [Scitis quia post bíduum Pascha fiet, et Fílius hóminis tradétur ut crucifigátur.], [You know that after two days shall be the pasch, and the Son of man shall be delivered up to be crucified.]),
  ("chronista", [Tunc congregáti sunt príncipes sacerdótum… et dicébant:], [Then were gathered together the chief priests… and they said:]),
  ("synagoga", [Non in die festo, ne forte tumúltus fíeret in pópulo.], [Not on the festival day, lest perhaps there should be a tumult among the people.]),
)

#liturgical-heading(2, "Stanzas")

#stanzas(
  (([Dies iræ, dies illa,], [Solvet sæclum in favílla:], [Teste David cum Sibýlla.]),
   ([Day of wrath and doom impending,], [David's word with Sibyl's blending,], [Heaven and earth in ashes ending.])),
  ([Quantus tremor est futúrus, \ Quando iudex est ventúrus, \ Cuncta stricte discussúrus!],
   [O what fear man's bosom rendeth, \ When from heaven the Judge descendeth, \ On whose sentence all dependeth!]),
  numbered: true,
)

#liturgical-heading(2, "Litany across both columns")

#litany-columns(
  ([Kýrie, eléison.], none), ([Christe, eléison.], none),
  [Sancta María,], [Sancta Dei Génitrix,], [Sancta Virgo vírginum,],
  [Sancte Míchaël,], [Sancte Gábriel,], [Sancte Ráphaël,],
  [Omnes sancti Angeli et Archángeli,],
  ([Omnes sancti Angeli et Archángeli,], [oráte pro nobis.]),
  response: [ora pro nobis.],
)

#liturgical-heading(2, "Triple chant")

#triple-chant(
  [Lumen Christi.], [The light of Christ.],
  [Deo grátias.], [Thanks be to God.],
  rubric-text: [Sung three times, each time on a higher pitch.],
)

#liturgical-heading(2, "Scores")

#score(
  image("tests/fixtures/score.svg"),
  label: [Introitus · VII],
  reference: [Ps. 46:2],
  translation: [O clap your hands, all ye nations: shout unto God with the voice of joy.],
  source: [Source and licence line, supplied by the document.],
)

#score(
  image("tests/fixtures/score.svg"),
  image("tests/fixtures/score.svg"),
  label: [Sequentia],
)

#score(
  image("tests/fixtures/score.svg"),
  label: [Communio],
  translation: [The translation, beside the score.],
  beside: true,
)

#liturgical-heading(2, "Language modes and hanging indent")

#configure(languages: "latin")
#dialogue(..texts.dominus-vobiscum)
#configure(languages: "vernacular")
#dialogue(..texts.dominus-vobiscum)
#configure(languages: "both", hanging-indent: false)
#celebrant([Without the hanging indent the wrapped lines of a long versicle return to the margin under the symbol.], [Without the hanging indent the wrapped lines of a long versicle return to the margin under the symbol.])
#configure(hanging-indent: true)
#celebrant([With the hanging indent the wrapped lines of a long versicle align with the text after the symbol.], [With the hanging indent the wrapped lines of a long versicle align with the text after the symbol.])

#configure(latin-style: "normal")

// =============================================================================
// END
// =============================================================================

// The back cover pads the document to a multiple of four pages.
#back-cover()
