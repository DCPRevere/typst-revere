# Changelog

## 0.3.0 — December 2026

Requires Typst 0.15.

### Removed
- `calendar.typ`: `easter`, `advent-sunday` and `marian-antiphon-for`. The
  library typesets; the document chooses what is in season.

### Fixed
- EB Garamond printed U as V in Latin capitals (CORPVS, INTROITVS). Its Latin
  `locl` feature is now off on every Latin run.

### Added
- `score`: sets chant or music engraved elsewhere, from images supplied by
  the document, with label, reference, translation and source line.
- `propers.typ`: `proper`, `proper-label`, `proper-names`, `introit` and
  `commemorations`.
- `rites.typ`: `passion` with `passion-roles` and `passion-key`; `stanzas`;
  `litany-columns`; `triple-chant`.
- Settings `languages` (`"both"`, `"latin"`, `"vernacular"`) and
  `hanging-indent`; `marked` applies the indent.
- `templates/small-card.typ`: `small-card-setup`, `memorial-card`, `mass-card`.
- `templates/print.typ`: `bleed:` and `crop-marks:` on every wrapper,
  `impose` for printer's spreads, `enlarge` for large print, `paper-sizes`,
  `trim-size`, `print-page`.
- CI: visual regression against reference images, checks of imposed, enlarged
  and bled page sizes, and checks of what is printed and what is refused
  (`tests/output.sh`).

## 0.2.0 — December 2026

Requires Typst 0.15.

### Fixed
- English was hyphenated by Latin rules ("Throu-gh", "stren-gth") and given
  Latin guillemets. Each column now carries its own language; the document
  language is the vernacular.
- Latin in cards and sheets was hyphenated by English rules.
- Headings could be left alone at the foot of a page. They are now sticky.
- `rubric-text`, `body-text`, `title-text`, `subtitle-text`,
  `section-heading`, `liturgical-heading` and the drop capitals forced
  Libertinus Serif into documents set in another font. They now inherit.
- `antiphon` printed the antiphon in red. Only the label is red now.
- `gloria-patri` printed ✠ inside the doxology. It is now two verses with
  their mediants, and says "Holy Ghost".
- The collect conclusions said "Holy Spirit"; traditional English is "Holy
  Ghost".
- `colophon` printed "Deo Gratias" unaccented and capitalised.
- `booklet-setup` stored no PDF title.

### Added
- Document settings: `configure`, and `gutter:`, `latin-style:` and
  `vernacular:` on every wrapper. Every element takes `auto`.
- `parallel`, `latin-text` and `vernacular-text`, the foundation of every
  bilingual element.
- Real headings: bookmarks, `outline()`, PDF/UA tagging.
  `liturgical-heading(appearance:)` separates the look from the outline level.
  `styled-heading` builds new heading styles.
- `texts`: the common prayers in Latin and traditional English.
- `calendar.typ`: `easter`, `advent-sunday`, `marian-antiphon-for`.
- `conclusions`, with every form of the orations' conclusion; `collect`
  accepts each.
- `back-cover`, which pads a booklet to a multiple of four pages.
- `booklet-setup(running-head:, author:, keywords:, vernacular:,
  latin-style:, gutter:, header-from:, footer-from:, size:)`.
- `title-page(conjunction:)`, and `person-2: none` for one name.
- `imprimatur(nihil-obstat:, censor-title:)`.
- `ordinary(dropcap:, level:)`; `chant` and `alleluia` take `level:`.
- Unit tests under `tests/`; CI checks bookmarks and PDF/UA-1.

### Changed
- Booklets set Latin in italic by default (`latin-style: "italic"`). Pass
  `latin-style: "normal"` to `booklet-setup` for the old behaviour.
- The default gutter is 10mm everywhere; the missal elements used 8mm.
  `column-gutter-narrow` remains for callers who want it.
- The `holy-spirit` conclusion is deprecated; use `per-eundem-eiusdem`, or
  `eiusdem` when the Son is not named.

### Removed
- `participants`, which was wedding-specific, and the deprecated
  `participants-generic`. Use `participants-list`.

## 0.1.0

First release.
