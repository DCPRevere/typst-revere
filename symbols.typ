// Liturgical symbols
// Uses Noto Serif for glyphs that EB Garamond and Libertinus lack.
//
// Noto Serif covers ℣ (U+2123), ℟ (U+211F) and † (U+2020), but NOT the Maltese
// cross ✠ (U+2720). Naming one font that lacks the glyph leaves the choice to
// whatever the build machine happens to hold, so the cross gets an explicit
// stack. Keep a font carrying U+2720 installed; see README.md.

#import "colours.typ": (rubric-red, gold)

/// Fonts that carry ℣, ℟ and †
#let font-symbol = ("Noto Serif", "DejaVu Sans")

/// Fonts that carry the Maltese cross ✠ (U+2720)
#let font-cross = ("Symbola", "DejaVu Sans", "FreeSerif", "Noto Serif")

/// Versicle marker (℣) - for celebrant/leader lines
#let sym-versicle(colour: rubric-red) = text(font: font-symbol, fill: colour, "℣")

/// Response marker (℟) - for people's responses
#let sym-response(colour: rubric-red) = text(font: font-symbol, fill: colour, "℟")

/// Maltese cross (✠) - for blessings, invocations
#let sym-cross(colour: none) = {
  if colour == none {
    text(font: font-cross, "✠")
  } else {
    text(font: font-cross, fill: colour, "✠")
  }
}

/// Latin cross (†) - for sign of cross, deaths
#let sym-dagger(colour: none) = {
  if colour == none {
    text(font: font-symbol, "†")
  } else {
    text(font: font-symbol, fill: colour, "†")
  }
}

// Convenience aliases with preset colours
#let sym-V = sym-versicle()
#let sym-R = sym-response()
#let sym-cross-gold = sym-cross(colour: gold)
#let sym-cross-red = sym-cross(colour: rubric-red)
