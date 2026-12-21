// Elements for particular rites: the Passion, sequences and hymns in stanzas,
// litanies across both columns, and chants sung three times.

#import "colours.typ": rubric-red
#import "typography.typ": sizes
#import "symbols.typ": (sym-cross, sym-V, sym-R)
#import "settings.typ": (settings, setting)
#import "bilingual.typ": (parallel, latin-text, marked, para-space)
#import "liturgical.typ": rubric

// =============================================================================
// THE PASSION
// =============================================================================

/// The parts of the Passion and their sigla, in each language.
/// Pass a dictionary of the same shape as `roles:` to change them.
#let passion-roles = (
  christus: (sigil: sym-cross(colour: rubric-red), latin: [Christus], english: [Christ]),
  chronista: (sigil: text(fill: rubric-red)[C.], latin: [Chronista], english: [The Narrator]),
  synagoga: (sigil: text(fill: rubric-red)[S.], latin: [Synagoga], english: [The People and others]),
)

/// The key to the sigla, as one line in each language.
#let passion-key(roles: passion-roles, gutter: auto) = {
  let line(lang) = roles.values().map(r => [#r.sigil #r.at(lang)]).join([ #h(0.6em) ])
  v(para-space, weak: true)
  parallel(
    text(size: sizes.rubric, line("latin")),
    text(size: sizes.rubric, line("english")),
    gutter: gutter,
    align: center,
  )
  v(para-space, weak: true)
}

/// The Passion, sung in parts.
///
/// Each part is `(role, latin, english)`, where `role` is a key of `roles`.
/// A new part begins wherever the singer changes, even mid-sentence; each
/// becomes a row, so the Latin and the vernacular stay in step.
///
/// ```typst
/// #passion(
///   ("chronista", [In illo témpore: Dixit Iesus discípulis suis:],
///                 [At that time: Jesus said to His disciples:]),
///   ("christus", [Scitis quia post bíduum Pascha fiet…],
///                [You know that after two days shall be the pasch…]),
/// )
/// ```
#let passion(
  ..parts,
  roles: passion-roles,
  key: true,
  gutter: auto,
  latin-style: auto,
) = {
  let parts = parts.pos()
  for part in parts {
    assert(
      type(part) == array and part.len() == 3,
      message: "passion: each part is (role, latin, english), got " + repr(part),
    )
    assert(
      part.first() in roles,
      message: "passion: unknown role " + repr(part.first()) + "; expected one of " + repr(roles.keys()),
    )
  }
  if key { passion-key(roles: roles, gutter: gutter) }
  v(para-space, weak: true)
  parallel(
    ..parts
      .map(((role, l, e)) => {
        let sigil = roles.at(role).sigil
        (marked(sigil, latin-text(l, style: latin-style)), marked(sigil, e))
      })
      .flatten(),
    gutter: gutter,
    row-gutter: 0.45em,
  )
  v(para-space, weak: true)
}

// =============================================================================
// STANZAS
// =============================================================================

/// Lines of a stanza: an array of lines, or content with its own `\` breaks.
#let stanza-lines(body) = if type(body) == array { body.join(linebreak()) } else { body }

/// A sequence or hymn set in stanzas, each Latin stanza beside its translation.
/// Lines are kept as given, never justified. A stanza is never split across a
/// page.
///
/// Each stanza is `(latin, english)`; each side is an array of lines or
/// content with `\` line breaks.
///
/// ```typst
/// #stanzas(
///   (([Dies iræ, dies illa,], [Solvet sæclum in favílla:], [Teste David cum Sibýlla.]),
///    ([Day of wrath and doom impending,], [David's word with Sibyl's blending,],
///     [Heaven and earth in ashes ending.])),
/// )
/// ```
#let stanzas(
  ..pairs,
  numbered: false,
  colour: rubric-red,
  gutter: auto,
  latin-style: auto,
) = {
  let pairs = pairs.pos()
  for pair in pairs {
    assert(
      type(pair) == array and pair.len() == 2,
      message: "stanzas: each stanza is (latin, english), got " + repr(pair),
    )
  }
  v(para-space, weak: true)
  for (i, (l, e)) in pairs.enumerate() {
    let number = if numbered { text(fill: colour)[#(i + 1). ] }
    block(breakable: false, {
      set par(justify: false)
      parallel(
        [#number#latin-text(stanza-lines(l), style: latin-style)],
        [#number#stanza-lines(e)],
        gutter: gutter,
      )
    })
    v(para-space, weak: true)
  }
}

// =============================================================================
// LITANIES ACROSS BOTH COLUMNS
// =============================================================================

/// A litany in one language, set across both columns to save space, with the
/// response to the right of each invocation.
///
/// Each invocation is content, which takes `response`, or `(invocation,
/// response)` to give its own; a `none` response leaves the line bare (Kyrie).
/// The list is divided evenly between the columns and kept on one page, so it
/// reads down each column in turn. Split a litany longer than a page into one
/// call per page.
///
/// ```typst
/// #litany-columns(
///   [Sancta María,], [Sancta Dei Génitrix,], [Sancta Virgo vírginum,],
///   response: [ora pro nobis.],
/// )
/// ```
#let litany-columns(
  ..invocations,
  response: none,
  columns: 2,
  lang: "la",
  gutter: auto,
) = {
  let lines = invocations.pos().map(item => {
    let (inv, resp) = if type(item) == array {
      assert(item.len() == 2, message: "litany-columns: an invocation with its own response is (invocation, response)")
      item
    } else { (item, response) }
    // Explicit paragraphs: `set par` does not reach inline content in a block.
    let inv = par(justify: false, hanging-indent: 1em, inv)
    // The response has its own cell, so it stays whole and at the right, level
    // with the last line of the invocation.
    if resp == none { block(width: 100%, inv) } else {
      grid(
        columns: (1fr, auto),
        column-gutter: 0.6em,
        align: (left + bottom, right + bottom),
        inv, text(weight: "bold", resp),
      )
    }
  })
  let per = calc.ceil(lines.len() / columns)
  let chunks = range(columns).map(c => lines.slice(
    calc.min(c * per, lines.len()),
    calc.min((c + 1) * per, lines.len()),
  ))
  v(para-space, weak: true)
  block(breakable: false, context grid(
    columns: (1fr,) * columns,
    column-gutter: setting("gutter", gutter),
    ..chunks.map(chunk => text(lang: lang, features: (locl: 0), stack(spacing: 0.4em, ..chunk))),
  ))
  v(para-space, weak: true)
}

// =============================================================================
// CHANTS SUNG THREE TIMES
// =============================================================================

/// A versicle and response sung several times, each time at a higher pitch,
/// as the Lumen Christi and the Ecce lignum Crucis. Each repetition is indented
/// a step further, so the rise is seen. The rubric, if any, is printed once.
#let triple-chant(
  v-latin,
  v-english,
  r-latin,
  r-english,
  times: 3,
  step: 1.2em,
  rubric-text: none,
  gutter: auto,
  latin-style: auto,
) = {
  assert(type(times) == int and times >= 1, message: "triple-chant: times must be a positive integer")
  if rubric-text != none { rubric(rubric-text) }
  v(para-space, weak: true)
  let indent(i, body) = if body == none { none } else { pad(left: step * i, body) }
  block(breakable: false, parallel(
    ..range(times)
      .map(i => (
        indent(i, marked(sym-V, latin-text(v-latin, style: latin-style))),
        indent(i, marked(sym-V, v-english)),
        indent(i, if r-latin != none { marked(sym-R, text(weight: "bold", latin-text(r-latin, style: latin-style))) }),
        indent(i, if r-english != none { marked(sym-R, text(weight: "bold", r-english)) }),
      ))
      .flatten(),
    gutter: gutter,
    row-gutter: 0.4em,
  ))
  v(para-space, weak: true)
}
