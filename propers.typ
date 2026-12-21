// The proper of the Mass: the labelled chants and prayers that change with the
// day, and the commemorations that follow the collect.
//
// The texts are the document's; these elements set them in the missal's form.

#import "colours.typ": rubric-red
#import "typography.typ": sizes
#import "symbols.typ": (sym-V, sym-R)
#import "bilingual.typ": (bilingual, parallel, latin-text, marked, celebrant, people, para-space)
#import "liturgical.typ": conclusions
// Renamed: `introit` has a `gloria-patri:` parameter.
#import "texts.typ": (gloria-patri as doxology, oremus)

/// The names of the propers, Latin and English, as printed in the missal.
#let proper-names = (
  introitus: ([Introitus], [Introit]),
  graduale: ([Graduale], [Gradual]),
  alleluia: ([Alleluia], [Alleluia]),
  tractus: ([Tractus], [Tract]),
  sequentia: ([Sequentia], [Sequence]),
  offertorium: ([Offertorium], [Offertory]),
  communio: ([Communio], [Communion]),
  oratio: ([Oratio], [Collect]),
  secreta: ([Secreta], [Secret]),
  postcommunio: ([Postcommunio], [Postcommunion]),
  lectio: ([Lectio], [Lesson]),
  epistola: ([Epistola], [Epistle]),
  evangelium: ([Evangelium], [Gospel]),
)

/// The label line of a proper: red small capitals in each column, with the
/// reference in italic. Sticky, so it stays with the text below.
#let proper-label(kind, reference: none, colour: rubric-red, gutter: auto) = {
  let (l, e) = if type(kind) == array {
    assert(kind.len() == 2, message: "proper: a custom label is (latin, english)")
    kind
  } else {
    assert(
      kind in proper-names,
      message: "proper: unknown proper " + repr(kind) + "; expected one of " + repr(proper-names.keys())
        + ", or a (latin, english) label",
    )
    proper-names.at(kind)
  }
  let line(name) = [
    #text(fill: colour, smallcaps(name))
    #if reference != none { h(0.5em); text(size: sizes.reference, style: "italic", reference) }
  ]
  block(width: 100%, sticky: true, below: 3pt, parallel(line(l), line(e), gutter: gutter))
}

/// A proper of the Mass.
///
/// `kind` is a key of `proper-names` (`"introitus"`, `"graduale"`,
/// `"offertorium"`...) or a `(latin, english)` label of your own. Each part
/// is `(latin, english)`, or `("V", latin, english)` for a verse marked ℣, or
/// `("R", latin, english)` for a response marked ℟.
///
/// ```typst
/// #proper("graduale",
///   ([Christus factus est pro nobis obédiens…], [Christ became obedient for us…]),
///   ("V", [Propter quod et Deus exaltávit illum…], [For which cause God also exalted Him…]),
///   reference: [Phil. 2:8-9],
/// )
/// ```
#let proper(
  kind,
  ..parts,
  reference: none,
  colour: rubric-red,
  gutter: auto,
  latin-style: auto,
) = {
  let rows = parts.pos().map(part => {
    assert(type(part) == array, message: "proper: each part is (latin, english) or (\"V\", latin, english)")
    if part.len() == 2 {
      let (l, e) = part
      (latin-text(l, style: latin-style), e)
    } else {
      assert(
        part.len() == 3 and part.first() in ("V", "R"),
        message: "proper: a marked part is (\"V\", latin, english) or (\"R\", latin, english)",
      )
      let (m, l, e) = part
      let sym = if m == "V" { sym-V } else { sym-R }
      (marked(sym, latin-text(l, style: latin-style)), marked(sym, e))
    }
  })
  v(10pt, weak: true)
  proper-label(kind, reference: reference, colour: colour, gutter: gutter)
  parallel(..rows.flatten(), gutter: gutter, row-gutter: para-space)
  v(para-space, weak: true)
}

/// The Introit: antiphon, psalm verse, Gloria Patri, and the antiphon again.
/// `gloria-patri: false` omits the doxology, as in Passiontide and at Requiems.
/// `repeat: false` leaves out the repeated antiphon.
#let introit(
  antiphon-latin,
  antiphon-english,
  verse-latin,
  verse-english,
  reference: none,
  verse-reference: none,
  gloria-patri: true,
  repeat: true,
  gutter: auto,
  latin-style: auto,
) = {
  let vref = if verse-reference != none { text(size: sizes.reference, style: "italic")[#verse-reference ] }
  let parts = (
    (antiphon-latin, antiphon-english),
    ("V", [#vref#verse-latin], [#vref#verse-english]),
  )
  if gloria-patri {
    parts.push(("V", doxology.latin, doxology.english))
  }
  if repeat { parts.push((antiphon-latin, antiphon-english)) }
  proper("introitus", ..parts, reference: reference, gutter: gutter, latin-style: latin-style)
}

/// Commemorations after the collect of the day.
///
/// The collect of the day is set with `collect`, with its own conclusion. The
/// commemorations follow, after "Orémus", and only the last takes the
/// conclusion and the Amen, as the rubrics direct. The conclusion is the long
/// one, as at Mass and in the Office; see `conclusions` for the others.
///
/// Each oration is `(latin, english)`, or `(title, latin, english)` with a
/// title such as `[Commemoratio S. Ioannis]` printed above it in red.
#let commemorations(
  ..orations,
  conclusion: "long",
  colour: rubric-red,
  gutter: auto,
  latin-style: auto,
) = {
  let orations = orations.pos()
  assert(orations.len() > 0, message: "commemorations: give at least one oration")
  if conclusion != none and conclusion not in conclusions {
    panic(
      "commemorations: unknown conclusion " + repr(conclusion)
        + "; expected one of " + repr(conclusions.keys()) + " or none",
    )
  }
  celebrant(..oremus, gutter: gutter, latin-style: latin-style)
  for oration in orations {
    assert(
      type(oration) == array and oration.len() in (2, 3),
      message: "commemorations: each oration is (latin, english) or (title, latin, english)",
    )
    let (title, l, e) = if oration.len() == 3 { oration } else { (none,) + oration }
    if title != none {
      block(sticky: true, width: 100%, above: 8pt, below: 4pt,
        align(center, text(size: sizes.rubric, style: "italic", fill: colour, title)))
    }
    bilingual(l, e, gutter: gutter, latin-style: latin-style)
  }
  if conclusion != none {
    let (l, e) = conclusions.at(conclusion)
    bilingual(l, e, gutter: gutter, latin-style: latin-style)
  }
  block(breakable: false, people([Amen.], [Amen.], gutter: gutter, latin-style: latin-style))
  v(6pt, weak: true)
}
