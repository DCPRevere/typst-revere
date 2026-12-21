// Colour definitions for liturgical documents
// Supports print mode (white background) vs screen mode (cream background)

/// Check for print mode via --input print=true
#let print-mode = sys.inputs.at("print", default: "false") == "true"

// Primary palette
#let gold = rgb("#CFB53B")
#let rubric-red = rgb("#9F1D35")
#let black = rgb("#1a1a1a")
#let cream = if print-mode { white } else { rgb("#F4F2EA") }

// Spot colour for print production (gold foil separation).
// Aliases gold so the two cannot drift apart.
#let spot-gold = gold

/// Mark content as intended for foil stamping.
/// Renders as gold. No spot-colour separation is produced; a print house needs
/// the foil areas supplied as a separate layer or artwork file.
#let foil(content) = text(fill: spot-gold, content)

// Colour presets for different document styles

/// Prayer card style: gold accents, decorative
#let colours-card = (
  accent: gold,
  rubric: rubric-red,
  text: black,
  background: cream,
)

/// Missal style: red accents, traditional
#let colours-missal = (
  accent: rubric-red,
  rubric: rubric-red,
  text: black,
  background: white,
)
