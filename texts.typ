// Common texts, Latin with traditional English
//
// Each prayer is typed once here, so that every document prints it the same
// way. Conventions:
//
// - Latin follows the 1962 typical editions in wording, with the accents
//   marked, the ligatures æ and œ, and i for j (Iesus, eius).
// - English is the traditional Catholic English of the hand missals: thou and
//   thee, with Thee, Thy and He capitalised when they refer to God, and "Holy
//   Ghost".
// - An asterisk in Latin marks the mediant of a verse to be sung.
//
// A prayer is a dictionary with `latin` and `english`, and usually `title`.
// Print it with `bilingual-text`, or take the parts yourself:
//
// ```typst
// #bilingual-text(texts.pater-noster)
// #let p = texts.ave-maria
// #bilingual(p.latin, p.english)
// ```
//
// A versicle and response is an array of four, in the order `dialogue` takes:
//
// ```typst
// #dialogue(..texts.dominus-vobiscum)
// ```

#import "bilingual.typ": bilingual
#import "symbols.typ": sym-cross

/// Print a prayer from this module. Extra arguments go to `bilingual`.
#let bilingual-text(prayer, ..args) = bilingual(prayer.latin, prayer.english, ..args)

// =============================================================================
// PRAYERS
// =============================================================================

#let signum-crucis = (
  title: [Signum Crucis],
  latin: [In nómine Patris, #sym-cross() et Fílii, et Spíritus Sancti. Amen.],
  english: [In the name of the Father, #sym-cross() and of the Son, and of the Holy Ghost. Amen.],
)

#let pater-noster = (
  title: [Pater Noster],
  latin: [Pater noster, qui es in cælis, sanctificétur nomen tuum. Advéniat regnum tuum. Fiat volúntas tua, sicut in cælo et in terra. Panem nostrum quotidiánum da nobis hódie. Et dimítte nobis débita nostra, sicut et nos dimíttimus debitóribus nostris. Et ne nos indúcas in tentatiónem. Sed líbera nos a malo. Amen.],
  english: [Our Father, who art in heaven, hallowed be Thy name; Thy kingdom come; Thy will be done on earth as it is in heaven. Give us this day our daily bread; and forgive us our trespasses, as we forgive them that trespass against us; and lead us not into temptation, but deliver us from evil. Amen.],
)

#let ave-maria = (
  title: [Ave Maria],
  latin: [Ave María, grátia plena, Dóminus tecum. Benedícta tu in muliéribus, et benedíctus fructus ventris tui, Iesus. Sancta María, Mater Dei, ora pro nobis peccatóribus, nunc et in hora mortis nostræ. Amen.],
  english: [Hail Mary, full of grace, the Lord is with thee; blessed art thou amongst women, and blessed is the fruit of thy womb, Jesus. Holy Mary, Mother of God, pray for us sinners, now and at the hour of our death. Amen.],
)

/// The doxology as a prayer. For the psalm form, in two verses, use the
/// `gloria-patri` element.
#let gloria-patri = (
  title: [Gloria Patri],
  latin: [Glória Patri, et Fílio, et Spirítui Sancto. Sicut erat in princípio, et nunc, et semper, et in sǽcula sæculórum. Amen.],
  english: [Glory be to the Father, and to the Son, and to the Holy Ghost. As it was in the beginning, is now, and ever shall be, world without end. Amen.],
)

#let credo-apostolorum = (
  title: [Symbolum Apostolorum],
  latin: [Credo in Deum, Patrem omnipoténtem, Creatórem cæli et terræ. Et in Iesum Christum, Fílium eius únicum, Dóminum nostrum: qui concéptus est de Spíritu Sancto, natus ex María Vírgine, passus sub Póntio Piláto, crucifíxus, mórtuus, et sepúltus: descéndit ad ínferos; tértia die resurréxit a mórtuis; ascéndit ad cælos; sedet ad déxteram Dei Patris omnipoténtis: inde ventúrus est iudicáre vivos et mórtuos. Credo in Spíritum Sanctum, sanctam Ecclésiam cathólicam, Sanctórum communiónem, remissiónem peccatórum, carnis resurrectiónem, vitam ætérnam. Amen.],
  english: [I believe in God, the Father Almighty, Creator of heaven and earth; and in Jesus Christ, His only Son, our Lord: who was conceived by the Holy Ghost, born of the Virgin Mary, suffered under Pontius Pilate, was crucified, died, and was buried. He descended into hell; the third day He rose again from the dead; He ascended into heaven, and sitteth at the right hand of God the Father Almighty; from thence He shall come to judge the living and the dead. I believe in the Holy Ghost, the holy Catholic Church, the communion of saints, the forgiveness of sins, the resurrection of the body, and life everlasting. Amen.],
)

/// The Confiteor in the Roman form. `to-priest: true` adds "et tibi, pater"
/// and "et te, pater", as at Mass and in confession; `false` gives the form
/// said privately. Religious orders with their own form, such as the
/// Dominicans, are not covered.
#let confiteor(to-priest: true) = {
  let (tibi-la, te-la, tibi-en, te-en) = if to-priest {
    ([, et tibi, pater], [, et te, pater], [, and to you, Father], [, and you, Father])
  } else {
    ([], [], [], [])
  }
  (
    title: [Confiteor],
    latin: [Confíteor Deo omnipoténti, beátæ Maríæ semper Vírgini, beáto Michaéli Archángelo, beáto Ioánni Baptístæ, sanctis Apóstolis Petro et Paulo, ómnibus Sanctis#tibi-la: quia peccávi nimis cogitatióne, verbo et ópere: mea culpa, mea culpa, mea máxima culpa. Ídeo precor beátam Maríam semper Vírginem, beátum Michaélem Archángelum, beátum Ioánnem Baptístam, sanctos Apóstolos Petrum et Paulum, omnes Sanctos#te-la, oráre pro me ad Dóminum Deum nostrum.],
    english: [I confess to almighty God, to blessed Mary ever Virgin, to blessed Michael the Archangel, to blessed John the Baptist, to the holy Apostles Peter and Paul, to all the Saints#tibi-en, that I have sinned exceedingly in thought, word, and deed: through my fault, through my fault, through my most grievous fault. Therefore I beseech blessed Mary ever Virgin, blessed Michael the Archangel, blessed John the Baptist, the holy Apostles Peter and Paul, all the Saints#te-en, to pray to the Lord our God for me.],
  )
}

#let sub-tuum = (
  title: [Sub Tuum Præsidium],
  latin: [Sub tuum præsídium confúgimus, sancta Dei Génitrix: nostras deprecatiónes ne despícias in necessitátibus: sed a perículis cunctis líbera nos semper, Virgo gloriósa et benedícta.],
  english: [We fly to thy patronage, O holy Mother of God; despise not our petitions in our necessities, but deliver us always from all dangers, O glorious and blessed Virgin.],
)

// =============================================================================
// VERSICLES AND RESPONSES
// =============================================================================
// (versicle Latin, versicle English, response Latin, response English)

#let dominus-vobiscum = (
  [Dóminus vobíscum.], [The Lord be with you.],
  [Et cum spíritu tuo.], [And with thy spirit.],
)

#let adiutorium = (
  [Adiutórium nostrum in nómine Dómini.], [Our help is in the name of the Lord.],
  [Qui fecit cælum et terram.], [Who made heaven and earth.],
)

#let domine-exaudi = (
  [Dómine, exáudi oratiónem meam.], [O Lord, hear my prayer.],
  [Et clamor meus ad te véniat.], [And let my cry come unto Thee.],
)

#let requiem = (
  [Réquiem ætérnam dona eis, Dómine.], [Eternal rest grant unto them, O Lord.],
  [Et lux perpétua lúceat eis.], [And let perpetual light shine upon them.],
)

#let benedicamus = (
  [Benedicámus Dómino.], [Let us bless the Lord.],
  [Deo grátias.], [Thanks be to God.],
)

/// "Orémus" with its English, for `celebrant(..texts.oremus)`.
#let oremus = ([Orémus.], [Let us pray.])

// =============================================================================
// ANTIPHONS OF OUR LADY
// =============================================================================
// `season` names when each is sung, in the Roman use.

#let marian-antiphons = (
  alma-redemptoris-mater: (
    title: [Alma Redemptoris Mater],
    season: [from Advent until the Purification],
    latin: [Alma Redemptóris Mater, quæ pérvia cæli porta manes, et stella maris, succúrre cadénti, súrgere qui curat, pópulo: tu quæ genuísti, natúra miránte, tuum sanctum Genitórem, Virgo prius ac postérius, Gabriélis ab ore sumens illud Ave, peccatórum miserére.],
    english: [Loving Mother of the Redeemer, who remainest the open gate of heaven and star of the sea, succour thy falling people who strive to rise: thou who, while nature marvelled, didst bear thy holy Creator, Virgin before and after, who from Gabriel's lips didst receive that Ave, have mercy on sinners.],
  ),
  ave-regina-caelorum: (
    title: [Ave Regina Cælorum],
    season: [from the Purification until Holy Week],
    latin: [Ave, Regína cælórum, ave, Dómina Angelórum: salve, radix, salve, porta, ex qua mundo lux est orta: gaude, Virgo gloriósa, super omnes speciósa: vale, o valde decóra, et pro nobis Christum exóra.],
    english: [Hail, O Queen of heaven, hail, O Lady of the Angels: hail, thou root, hail, thou gate, from whom unto the world a light hath arisen: rejoice, O glorious Virgin, lovely above all: farewell, most beautiful, and pray for us to Christ.],
  ),
  regina-caeli: (
    title: [Regina Cæli],
    season: [from Easter until Trinity Sunday],
    latin: [Regína cæli, lætáre, allelúia: quia quem meruísti portáre, allelúia, resurréxit, sicut dixit, allelúia: ora pro nobis Deum, allelúia.],
    english: [O Queen of heaven, rejoice, alleluia: for He whom thou didst merit to bear, alleluia, hath risen, as He said, alleluia: pray for us to God, alleluia.],
  ),
  salve-regina: (
    title: [Salve Regina],
    season: [from Trinity Sunday until Advent],
    latin: [Salve, Regína, Mater misericórdiæ, vita, dulcédo, et spes nostra, salve. Ad te clamámus, éxsules fílii Hevæ. Ad te suspirámus, geméntes et flentes in hac lacrimárum valle. Eia ergo, Advocáta nostra, illos tuos misericórdes óculos ad nos convérte. Et Iesum, benedíctum fructum ventris tui, nobis post hoc exsílium osténde. O clemens, o pia, o dulcis Virgo María.],
    english: [Hail, holy Queen, Mother of mercy, our life, our sweetness, and our hope. To thee do we cry, poor banished children of Eve; to thee do we send up our sighs, mourning and weeping in this valley of tears. Turn then, most gracious advocate, thine eyes of mercy towards us; and after this our exile show unto us the blessed fruit of thy womb, Jesus. O clement, O loving, O sweet Virgin Mary.],
  ),
)
