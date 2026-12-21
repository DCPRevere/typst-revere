// Revere - Liturgical Typesetting Library
// Bilingual Latin/vernacular documents for the traditional Catholic liturgy.
//
// Import this file for everything:
//   #import "../../lib/lib.typ": *
// The common prayers are a namespace, `texts`:
//   #bilingual-text(texts.pater-noster)

// =============================================================================
// CORE MODULES
// =============================================================================

// Document-wide settings: gutter, Latin style, vernacular language
#import "settings.typ": (configure, settings)

// Colour palette with print mode support
#import "colours.typ": (
  print-mode,
  gold, rubric-red, black, cream,
  spot-gold, foil,
  colours-card, colours-missal,
)

// Liturgical symbols (℣, ℟, ✠, †)
#import "symbols.typ": (
  font-symbol, font-cross,
  sym-versicle, sym-response, sym-cross, sym-dagger,
  sym-V, sym-R, sym-cross-gold, sym-cross-red,
)

// Typography: fonts, sizes, text functions, headings
#import "typography.typ": (
  font-garamond, font-libertinus,
  sizes, leading-body,
  body-text, rubric-text, title-text, subtitle-text,
  liturgical-dropcap,
  section-heading, liturgical-heading, styled-heading,
)

// Bilingual two-column layouts
#import "bilingual.typ": (
  column-gutter, column-gutter-narrow, para-space,
  parallel, latin-text, vernacular-text, marked,
  bilingual, bilingual-dropcap, bilingual-dropcap-latin, bilingual-rubric,
  celebrant, people, dialogue, dialogue-single,
)

// Liturgical elements (readings, mass parts, rubrics)
#import "liturgical.typ": (
  rubric, posture, note, crossref,
  reading, gospel,
  institution, ordinary, ordinary-dropcap, chant, alleluia,
  speaker, speaker-bilingual,
  music-reference, colophon,
  // Psalms and canticles
  antiphon, psalm-verse, gloria-patri,
  // Litanies
  litany,
  // Prayers and orations
  collect, conclusions, amen,
  // Annotations
  scripture-ref, seasonal, indulgence, instruction,
  // Blessings
  blessing, triple-invocation, imprimatur,
)

// The proper of the Mass and commemorations
#import "propers.typ": (proper-names, proper-label, proper, introit, commemorations)

// Particular rites: the Passion, stanzas, litanies across columns, triple chants
#import "rites.typ": (
  passion-roles, passion-key, passion,
  stanzas, litany-columns, triple-chant,
)

// Scores supplied by the document
#import "music.typ": (score)

// Common prayers, as the namespace `texts`, plus the helper that prints one
#import "texts.typ"
#import "texts.typ": bilingual-text

// =============================================================================
// TEMPLATES
// =============================================================================

// Prayer card template (A4, decorative)
#import "templates/card.typ": (
  card-page,
  border-frame, card-header, card-footer,
  card-face, prayer-cards,
)

// Booklet template (A5, saddle-stitch)
#import "templates/booklet.typ": (
  booklet-page, booklet-setup, back-cover,
  title-page, ceremony-title-page,
  participants-list,
)

// Small cards (A6): memorial and Mass cards
#import "templates/small-card.typ": (small-card-setup, memorial-card, mass-card)

// Print production: bleed, crop marks, imposition, large print
#import "templates/print.typ": (paper-sizes, trim-size, print-page, impose, enlarge)

// Single sheet template (A4, devotional)
#import "templates/sheet.typ": (
  sheet-page, sheet-page-compact,
  devotional-sheet,
  sheet-title, sheet-title-bilingual,
  divider, cross-divider,
  hymn-title, verse, hymn-columns,
)
