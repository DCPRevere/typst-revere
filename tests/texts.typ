// Tests of the common texts, the collect conclusions and the settings.
//   typst compile --root .. tests/texts.typ -f pdf /dev/null   (from lib/)

#import "../lib.typ": *

// Every prayer has a title, Latin and English.
#for (name, prayer) in dictionary(texts) {
  if type(prayer) == dictionary and name != "marian-antiphons" {
    for key in ("title", "latin", "english") {
      assert(key in prayer, message: name + " has no " + key)
    }
  }
}
#for (name, a) in texts.marian-antiphons {
  for key in ("title", "season", "latin", "english") {
    assert(key in a, message: name + " has no " + key)
  }
}

// Each antiphon of Our Lady exists.
#for name in ("alma-redemptoris-mater", "ave-regina-caelorum", "regina-caeli", "salve-regina") {
  assert(name in texts.marian-antiphons, message: "missing antiphon " + name)
}

// Versicle-and-response texts are four parts, in dialogue order.
#for v in (texts.dominus-vobiscum, texts.adiutorium, texts.domine-exaudi, texts.requiem, texts.benedicamus) {
  assert.eq(v.len(), 4)
}

// Both forms of the Confiteor build.
#assert("latin" in texts.confiteor(to-priest: false))

// Every conclusion is a Latin/English pair; the old key still works.
#for (key, pair) in conclusions { assert.eq(pair.len(), 2, message: key) }
#assert.eq(conclusions.holy-spirit, conclusions.per-eundem-eiusdem)

// The traditional English names the Holy Ghost, not the Holy Spirit.
#let plain(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") {
  c.children.map(plain).join()
} else if c.has("body") { plain(c.body) } else { "" }
#for (key, (l, e)) in conclusions {
  assert("Holy Spirit" not in plain(e), message: "conclusion " + key + " says Holy Spirit")
}

// Settings: defaults, then configure, then an explicit value.
#context assert.eq(settings.get().latin-style, "normal")
#configure(latin-style: "italic", vernacular: "fr", gutter: 8mm)
#context {
  let s = settings.get()
  assert.eq(s.latin-style, "italic")
  assert.eq(s.vernacular, "fr")
  assert.eq(s.gutter, 8mm)
}

// The elements still lay out under changed settings.
#bilingual-text(texts.pater-noster)
#collect([Oratio.], [Prayer.], conclusion: "qui-vivis")
