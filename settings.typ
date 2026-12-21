// Document-wide settings
//
// Every bilingual element reads its defaults from here, so a document states
// its gutter, Latin style and vernacular once instead of on every call. The
// document wrappers (booklet-setup, prayer-cards, devotional-sheet) set them;
// `configure` changes them from any point onwards.
//
// A parameter left at `auto` takes the setting. An explicit value wins.

/// The settings a document starts with when no wrapper changes them.
#let defaults = (
  // Space between the Latin and the vernacular column.
  gutter: 10mm,
  // "italic" sets Latin in italic (missal style); "normal" leaves it upright.
  latin-style: "normal",
  // ISO 639 code of the right-hand column, for hyphenation and quotation marks.
  vernacular: "en",
  // "both" sets Latin and vernacular side by side; "latin" or "vernacular"
  // sets that language alone, across the full width.
  languages: "both",
  // Indent the wrapped lines of a ℣, ℟ or role line to align with its text.
  hanging-indent: true,
  // Print production: bleed beyond the trim, and crop marks outside it.
  bleed: 0mm,
  crop-marks: false,
)

#let latin-styles = ("normal", "italic")
#let language-modes = ("both", "latin", "vernacular")

#let settings = state("revere-settings", defaults)

#let check(key, value) = {
  assert(
    key in defaults,
    message: "revere: unknown setting " + repr(key) + "; expected one of " + repr(defaults.keys()),
  )
  if key == "latin-style" {
    assert(
      value in latin-styles,
      message: "revere: latin-style must be one of " + repr(latin-styles) + ", got " + repr(value),
    )
  }
  if key == "vernacular" {
    assert(type(value) == str, message: "revere: vernacular must be a language code such as \"en\"")
  }
  if key == "gutter" or key == "bleed" {
    assert(type(value) == length, message: "revere: " + key + " must be a length such as 3mm")
  }
  if key == "languages" {
    assert(
      value in language-modes,
      message: "revere: languages must be one of " + repr(language-modes) + ", got " + repr(value),
    )
  }
  if key == "hanging-indent" or key == "crop-marks" {
    assert(type(value) == bool, message: "revere: " + key + " must be true or false")
  }
}

// Set once, by the document wrapper: the page is already built when a later
// `configure` runs, so changing them there would do nothing.
#let page-settings = ("bleed", "crop-marks")

/// For the document wrappers: set any setting, the page's included.
#let configure-document(..args) = {
  for (key, value) in args.named() { check(key, value) }
  settings.update(s => s + args.named())
}

/// Change document-wide settings from this point on. `bleed` and `crop-marks`
/// are the exception: give them to the document wrapper.
///
/// ```typst
/// #configure(latin-style: "italic", vernacular: "fr")
/// ```
#let configure(..args) = {
  assert(args.pos().len() == 0, message: "revere: configure takes named arguments only")
  for key in args.named().keys() {
    assert(
      key not in page-settings,
      message: "revere: " + key + " shapes the page, so give it to the document wrapper: booklet-setup.with("
        + key + ": ..)",
    )
  }
  configure-document(..args)
}

/// Resolve a parameter against the settings. Must be called inside `context`.
#let setting(key, value) = {
  if value == auto { settings.get().at(key) } else {
    check(key, value)
    value
  }
}
