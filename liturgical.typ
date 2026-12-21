// Liturgical text functions for Mass, sacraments, and devotions
//
// Liturgical text is black; red is reserved for rubrics, labels and symbols.
// Latin follows the document's Latin style (see settings.typ) unless a
// function is given `latin-style:`.

#import "colours.typ": (rubric-red)
#import "typography.typ": (sizes, liturgical-heading)
#import "bilingual.typ": (
  bilingual, bilingual-dropcap-latin, dialogue, people, parallel, latin-text, marked, para-space,
)
#import "symbols.typ": (sym-versicle, sym-cross, sym-V)

// =============================================================================
// RUBRICS (Liturgical Instructions)
// =============================================================================

/// Rubric block - centred, constrained width, red italic
#let rubric(
  content,
  width: 70%,
  colour: rubric-red,
) = {
  v(8pt, weak: true)
  align(center)[
    #block(width: width)[
      #align(left)[
        #text(size: sizes.rubric, style: "italic", fill: colour, content)
      ]
    ]
  ]
  v(4pt, weak: true)
}

/// Posture instruction - centred smallcaps
#let posture(
  action,
  colour: rubric-red,
) = {
  v(8pt, weak: true)
  align(center, text(size: sizes.rubric, fill: colour, smallcaps(action)))
  v(8pt, weak: true)
}

/// Inline note - red italic
#let note(
  content,
  colour: rubric-red,
) = {
  v(4pt, weak: true)
  text(size: sizes.rubric, style: "italic", fill: colour, content)
  v(4pt, weak: true)
}

/// Cross-reference to another section. An alias of `note`.
#let crossref = note

/// Posture and rubric lines under a titled section
#let section-directions(posture-text, rubric-text) = {
  if posture-text != none {
    v(8pt, weak: true)
    align(center, text(size: sizes.rubric, fill: rubric-red, smallcaps(posture-text)))
  }
  if rubric-text != none {
    v(4pt, weak: true)
    align(center, block(width: 70%, align(left, text(
      size: sizes.rubric,
      style: "italic",
      fill: rubric-red,
      rubric-text,
    ))))
  }
}

// =============================================================================
// READINGS
// =============================================================================

/// Scripture reading with citation and Deo Gratias response
#let reading(
  citation-latin,
  citation-english,
  body-latin,
  body-english,
  gutter: auto,
  latin-style: auto,
) = {
  v(12pt, weak: true)
  parallel(
    text(size: sizes.rubric, style: "italic", citation-latin),
    text(size: sizes.rubric, style: "italic", citation-english),
    gutter: gutter,
  )
  v(6pt)
  bilingual(body-latin, body-english, gutter: gutter, latin-style: latin-style)
  v(6pt)
  block(breakable: false)[
    #people([Deo grátias.], [Thanks be to God.], gutter: gutter, latin-style: latin-style)
  ]
}

/// Gospel reading with Dominus Vobiscum and responses
#let gospel(
  citation-latin,
  citation-english,
  body-latin,
  body-english,
  gutter: auto,
  latin-style: auto,
) = {
  v(12pt, weak: true)
  dialogue(
    [Dóminus vobíscum.], [The Lord be with you.],
    [Et cum spíritu tuo.], [And with thy spirit.],
    gutter: gutter, latin-style: latin-style,
  )
  v(6pt)
  // Citation and its response are one unit: the ℟ must not open a page alone.
  block(breakable: false)[
    #parallel(
      [#sym-versicle() #h(0.3em) #sym-cross() #h(0.3em) #latin-text(citation-latin, style: latin-style)],
      [#sym-versicle() #h(0.3em) #sym-cross() #h(0.3em) #citation-english],
      gutter: gutter,
    )
    #v(2pt)
    #people([Glória tibi, Dómine.], [Glory be to Thee, O Lord.], gutter: gutter, latin-style: latin-style)
  ]
  v(6pt)
  bilingual(body-latin, body-english, gutter: gutter, latin-style: latin-style)
  v(6pt)
  block(breakable: false)[
    #people([Laus tibi, Christe.], [Praise be to Thee, O Christ.], gutter: gutter, latin-style: latin-style)
  ]
  v(12pt, weak: true)
}

// =============================================================================
// MASS PARTS
// =============================================================================

/// Words of Institution - bold uppercase Latin, centred with cross
#let institution(
  latin,
  english,
  colour: rubric-red,
) = {
  v(18pt)
  block(width: 100%, breakable: false)[
    #align(center)[
      #sym-cross(colour: colour)
      #v(12pt)
      #text(size: 12pt, weight: "bold", lang: "la", features: (locl: 0))[#upper(latin)]
      #v(6pt)
      #text(size: 12pt, style: "italic", english)
    ]
  ]
  v(18pt)
}

/// Ordinary of the Mass (Kyrie, Sanctus, Agnus Dei).
/// `level`: the title's place in the outline; it is always drawn small.
/// `dropcap: true` opens the Latin with a drop capital (Gloria, Credo).
#let ordinary(
  title,
  latin,
  english,
  rubric-text: none,
  posture-text: none,
  dropcap: false,
  level: 3,
  gutter: auto,
  latin-style: auto,
) = {
  liturgical-heading(level, title, appearance: 3)
  section-directions(posture-text, rubric-text)
  v(4pt)
  if dropcap {
    bilingual-dropcap-latin(latin, english, gutter: gutter, latin-style: latin-style)
  } else {
    bilingual(latin, english, gutter: gutter, latin-style: latin-style)
  }
  v(6pt, weak: true)
}

/// Ordinary with drop capital (Gloria, Credo). Same as `ordinary(dropcap: true)`.
#let ordinary-dropcap(..args) = ordinary(..args, dropcap: true)

/// Chant section with title and optional reference
#let chant(
  title,
  latin,
  english,
  reference: none,
  posture-text: none,
  level: 3,
  gutter: auto,
  latin-style: auto,
) = {
  liturgical-heading(level, title, appearance: 3, reference: reference)
  section-directions(posture-text, none)
  v(4pt)
  bilingual(latin, english, gutter: gutter, latin-style: latin-style)
  v(6pt, weak: true)
}

/// Alleluia with verse
#let alleluia(
  verse-latin,
  verse-english,
  reference: none,
  level: 3,
  gutter: auto,
  latin-style: auto,
) = {
  liturgical-heading(level, [Alleluia], appearance: 3, reference: reference)
  v(4pt)
  let say(l, e) = bilingual(l, e, gutter: gutter, latin-style: latin-style)
  say([Allelúia, allelúia.], [Alleluia, alleluia.])
  say(verse-latin, verse-english)
  say([Allelúia.], [Alleluia.])
  v(6pt, weak: true)
}

// =============================================================================
// SPEAKERS
// =============================================================================

/// Named speaker with single-language text
#let speaker(
  name,
  body,
) = {
  v(6pt, weak: true)
  align(center)[
    #block(width: 70%, breakable: false)[
      #smallcaps(name): \
      #body
    ]
  ]
  v(6pt, weak: true)
}

/// Named speaker with bilingual text
#let speaker-bilingual(
  name,
  latin,
  english,
  gutter: auto,
  latin-style: auto,
) = {
  v(12pt, weak: true)
  block(sticky: true, width: 100%, align(center, smallcaps(name)))
  v(6pt)
  bilingual(latin, english, gutter: gutter, latin-style: latin-style)
  v(6pt, weak: true)
}

// =============================================================================
// MUSIC REFERENCES
// =============================================================================

/// Music reference with title and composer
#let music-reference(
  title,
  composer,
) = {
  v(6pt, weak: true)
  align(center)[
    #text(style: "italic", title)
    #h(0.5em)
    #text[(#composer)]
  ]
  v(6pt, weak: true)
}

// =============================================================================
// PSALMS AND CANTICLES
// =============================================================================

/// Antiphon - framing text for psalms. The label "Ant." is red; the antiphon
/// itself is liturgical text and so is black, as in the printed books.
#let antiphon(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
  colour: rubric-red,
  label: [Ant.],
) = {
  v(6pt, weak: true)
  parallel(
    [#text(fill: colour, label) #latin-text(latin, style: latin-style)],
    [#text(fill: colour, label) #english],
    gutter: gutter,
  )
  v(6pt, weak: true)
}

/// Psalm verse. Use * in the text to mark the mediant pause.
#let psalm-verse(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
) = {
  parallel(latin-text(latin, style: latin-style), english, gutter: gutter)
  v(3pt, weak: true)
}

/// Gloria Patri (doxology) - standard ending for psalms, as two verses.
/// The printed breviary marks no sign of the cross here; nor does this.
#let gloria-patri(
  gutter: auto,
  latin-style: auto,
) = {
  v(6pt, weak: true)
  psalm-verse(
    [Glória Patri, et Fílio, \* et Spirítui Sancto.],
    [Glory be to the Father, and to the Son, and to the Holy Ghost.],
    gutter: gutter, latin-style: latin-style,
  )
  psalm-verse(
    [Sicut erat in princípio, et nunc, et semper, \* et in sǽcula sæculórum. Amen.],
    [As it was in the beginning, is now, and ever shall be, world without end. Amen.],
    gutter: gutter, latin-style: latin-style,
  )
  v(6pt, weak: true)
}

// =============================================================================
// LITANIES
// =============================================================================

/// Litany invocation with response
#let litany(
  invocation-latin,
  invocation-english,
  response-latin,
  response-english,
  gutter: auto,
  latin-style: auto,
) = {
  parallel(
    [#latin-text(invocation-latin, style: latin-style) #h(1fr) #text(weight: "bold", latin-text(response-latin, style: latin-style))],
    [#invocation-english #h(1fr) #text(weight: "bold", response-english)],
    gutter: gutter,
  )
  v(2pt, weak: true)
}

// =============================================================================
// PRAYERS AND ORATIONS
// =============================================================================

/// The conclusions of the orations, Latin and English. Choose by the prayer:
///
/// - `short`: addressed to the Father, in the short form (Ritual, blessings)
/// - `long`: addressed to the Father (Mass, Office)
/// - `eiusdem`: the Holy Ghost is named in the prayer ("in unitate eiusdem")
/// - `per-eundem`: the Son is named in the prayer ("Per eundem Dominum")
/// - `per-eundem-eiusdem`: both are named
/// - `per-eundem-short`: the short form of `per-eundem`
/// - `qui-tecum`: the Son is named at the end of the prayer
/// - `qui-tecum-short`: the short form of the same
/// - `qui-vivis`: addressed to the Son
/// - `qui-vivis-short`: the short form of the same
/// - `holy-spirit`: deprecated alias of `per-eundem-eiusdem`, kept from 0.1
#let conclusions = (
  short: (
    [Per Christum Dóminum nostrum.],
    [Through Christ our Lord.],
  ),
  long: (
    [Per Dóminum nostrum Iesum Christum, Fílium tuum, qui tecum vivit et regnat in unitáte Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Through our Lord Jesus Christ, Thy Son, who liveth and reigneth with Thee in the unity of the Holy Ghost, God, world without end.],
  ),
  eiusdem: (
    [Per Dóminum nostrum Iesum Christum, Fílium tuum, qui tecum vivit et regnat in unitáte eiúsdem Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Through our Lord Jesus Christ, Thy Son, who liveth and reigneth with Thee in the unity of the same Holy Ghost, God, world without end.],
  ),
  per-eundem: (
    [Per eúndem Dóminum nostrum Iesum Christum, Fílium tuum, qui tecum vivit et regnat in unitáte Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Through the same Jesus Christ, Thy Son, our Lord, who liveth and reigneth with Thee in the unity of the Holy Ghost, God, world without end.],
  ),
  per-eundem-eiusdem: (
    [Per eúndem Dóminum nostrum Iesum Christum, Fílium tuum, qui tecum vivit et regnat in unitáte eiúsdem Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Through the same Jesus Christ, Thy Son, our Lord, who liveth and reigneth with Thee in the unity of the same Holy Ghost, God, world without end.],
  ),
  per-eundem-short: (
    [Per eúndem Christum Dóminum nostrum.],
    [Through the same Christ our Lord.],
  ),
  qui-tecum: (
    [Qui tecum vivit et regnat in unitáte Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Who liveth and reigneth with Thee in the unity of the Holy Ghost, God, world without end.],
  ),
  qui-tecum-short: (
    [Qui vivit et regnat in sǽcula sæculórum.],
    [Who liveth and reigneth world without end.],
  ),
  qui-vivis: (
    [Qui vivis et regnas cum Deo Patre in unitáte Spíritus Sancti, Deus, per ómnia sǽcula sæculórum.],
    [Who livest and reignest with God the Father in the unity of the Holy Ghost, God, world without end.],
  ),
  qui-vivis-short: (
    [Qui vivis et regnas in sǽcula sæculórum.],
    [Who livest and reignest world without end.],
  ),
)
#let conclusions = conclusions + (holy-spirit: conclusions.per-eundem-eiusdem)

/// Collect/Oration - formal prayer with conclusion and Amen.
/// conclusion: a key of `conclusions`, or none for no conclusion formula.
#let collect(
  latin,
  english,
  conclusion: "short",
  gutter: auto,
  latin-style: auto,
) = {
  if conclusion != none and conclusion not in conclusions {
    panic(
      "collect: unknown conclusion " + repr(conclusion)
        + "; expected one of " + repr(conclusions.keys()) + " or none",
    )
  }
  v(6pt, weak: true)
  bilingual(latin, english, gutter: gutter, latin-style: latin-style)
  v(4pt)
  if conclusion != none {
    let (l, e) = conclusions.at(conclusion)
    bilingual(l, e, gutter: gutter, latin-style: latin-style)
  }
  block(breakable: false)[
    #people([Amen.], [Amen.], gutter: gutter, latin-style: latin-style)
  ]
  v(6pt, weak: true)
}

/// Amen block - styled prayer ending
#let amen(
  gutter: auto,
  latin-style: auto,
) = {
  v(4pt, weak: true)
  parallel(
    text(weight: "bold", latin-text([Amen.], style: latin-style)),
    text(weight: "bold")[Amen.],
    gutter: gutter,
  )
  v(6pt, weak: true)
}

// =============================================================================
// ANNOTATIONS AND MARKERS
// =============================================================================

/// Scripture citation - formatted biblical reference
#let scripture-ref(
  book,
  chapter,
  verses,
) = {
  text(size: sizes.rubric, style: "italic")[#book #chapter:#verses]
}

/// Seasonal marker - indicates liturgical season
#let seasonal(
  season,
  colour: rubric-red,
) = {
  v(4pt, weak: true)
  align(center)[
    #text(size: sizes.rubric, fill: colour, style: "italic")[(#season)]
  ]
  v(4pt, weak: true)
}

/// Indulgence note - for traditional prayer books
#let indulgence(
  content,
  colour: rubric-red,
) = {
  v(4pt, weak: true)
  align(center)[
    #text(size: 8pt, fill: colour, style: "italic")[#content]
  ]
  v(4pt, weak: true)
}

/// Instruction text - plain explanatory text
#let instruction(
  content,
) = {
  v(8pt, weak: true)
  text(content)
  v(6pt, weak: true)
}

// =============================================================================
// BLESSINGS
// =============================================================================

/// Blessing formula - priest's blessing with cross
#let blessing(
  latin,
  english,
  gutter: auto,
  latin-style: auto,
  colour: rubric-red,
) = {
  v(12pt, weak: true)
  // Formula, cross and Amen are one unit: the people must see all three together.
  block(breakable: false)[
    #parallel(
      marked(sym-V, latin-text(latin, style: latin-style)),
      marked(sym-V, english),
      gutter: gutter,
    )
    #v(4pt)
    #parallel(
      sym-cross(colour: colour),
      sym-cross(colour: colour),
      gutter: gutter,
      align: center,
    )
    #v(4pt)
    #people([Amen.], [Amen.], gutter: gutter, latin-style: latin-style)
  ]
  v(6pt, weak: true)
}

/// Triple invocation (e.g., "Holy God, Holy Mighty One...")
#let triple-invocation(
  latin-1, english-1,
  latin-2, english-2,
  latin-3, english-3,
  gutter: auto,
  latin-style: auto,
) = {
  v(6pt, weak: true)
  bilingual(latin-1, english-1, gutter: gutter, latin-style: latin-style)
  bilingual(latin-2, english-2, gutter: gutter, latin-style: latin-style)
  bilingual(latin-3, english-3, gutter: gutter, latin-style: latin-style)
  v(6pt, weak: true)
}

// =============================================================================
// COLOPHONS
// =============================================================================

/// A.M.D.G. colophon with optional Deo gratias
#let colophon(
  include-deo-gratias: true,
) = {
  v(1fr)
  align(center)[
    #text(size: 10pt, smallcaps("A.M.D.G."))
    #if include-deo-gratias {
      v(8pt)
      text(size: 9pt, style: "italic", lang: "la", features: (locl: 0))[Deo grátias.]
    }
  ]
  v(24pt)
}

/// Imprimatur block - for official approvals.
/// `nihil-obstat`: the censor's name, printed above the imprimatur when given.
/// `censor-title`: printed after the censor's name.
#let imprimatur(
  ordinary,
  diocese,
  date,
  nihil-obstat: none,
  censor-title: [Censor deputatus],
) = {
  v(12pt, weak: true)
  align(center, text(lang: "la", features: (locl: 0))[
    #if nihil-obstat != none {
      text(size: 9pt, smallcaps("Nihil obstat"))
      v(4pt)
      text(size: 9pt)[#nihil-obstat]
      v(2pt)
      text(size: 8pt, style: "italic", censor-title)
      v(8pt)
    }
    #text(size: 9pt, smallcaps("Imprimatur"))
    #v(4pt)
    #text(size: 9pt)[#sym-cross() #ordinary]
    #v(2pt)
    #text(size: 8pt, style: "italic")[#diocese]
    #v(2pt)
    #text(size: 8pt)[#date]
  ])
  v(12pt, weak: true)
}
