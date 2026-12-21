// Booklet template - A5 saddle-stitch format
// For wedding missals, devotional booklets, orders of service

#import "../colours.typ": (black, rubric-red)
#import "../typography.typ": (font-libertinus, sizes, leading-body)
#import "../symbols.typ": (sym-cross)
#import "../settings.typ": (configure-document)
#import "print.typ": (print-page)

// =============================================================================
// PAGE CONFIGURATION
// =============================================================================

/// Default page settings for A5 saddle-stitch booklet
#let booklet-page = (
  paper: "a5",
  margin: (
    inside: 18mm,   // Binding edge - extra space for saddle-stitch
    outside: 15mm,
    top: 20mm,
    bottom: 18mm,
  ),
)

/// Document wrapper for an A5 booklet.
///
/// - `title`: the document title, stored in the PDF.
/// - `running-head`: the line at the top of each page; defaults to `title`.
/// - `author`, `keywords`: stored in the PDF.
/// - `vernacular`: language of the right-hand column and of the rubrics.
/// - `latin-style`: "italic" (missal style, the default) or "normal".
/// - `gutter`: space between the columns.
/// - `header-from`, `footer-from`: first page carrying the running head and
///   the page number. The title page and its verso carry neither by default.
/// - `languages`: "both", or "latin" / "vernacular" for one language alone.
/// - `bleed`, `crop-marks`: for a print shop. See templates/print.typ.
#let booklet-setup(
  title: none,
  running-head: auto,
  author: (),
  keywords: (),
  font: font-libertinus,
  size: sizes.body-small,
  vernacular: "en",
  latin-style: "italic",
  gutter: 10mm,
  header-from: 3,
  footer-from: 2,
  languages: "both",
  bleed: 0mm,
  crop-marks: false,
  body,
) = {
  let head = if running-head == auto { title } else { running-head }
  set document(title: title, author: author, keywords: keywords)
  // fill: black is the palette's #1a1a1a, not pure #000, matching the card template.
  set text(font: font, size: size, fill: black, lang: vernacular)
  set page(
    ..print-page(booklet-page.paper, booklet-page.margin, bleed: bleed, crop-marks: crop-marks),
    header: context {
      if counter(page).get().first() >= header-from and head != none {
        align(center, text(size: sizes.rubric, style: "italic", head))
      }
    },
    footer: context {
      if counter(page).get().first() >= footer-from {
        align(center, text(size: sizes.footer, str(counter(page).get().first())))
      }
    },
  )
  set par(justify: true, leading: leading-body)
  configure-document(
    vernacular: vernacular,
    latin-style: latin-style,
    gutter: gutter,
    languages: languages,
    bleed: bleed,
    crop-marks: crop-marks,
  )
  body
}

// =============================================================================
// SADDLE STITCHING
// =============================================================================

/// Blank pages, then a back cover, so that the booklet's page count is a
/// multiple of `multiple` (4 for saddle stitching). The blank pages and the
/// cover carry no running head or page number. Call it last.
///
/// `body` is the content of the back cover; by default a red cross.
#let back-cover(
  body: auto,
  multiple: 4,
  cross-colour: rubric-red,
) = {
  assert(type(multiple) == int and multiple >= 1, message: "back-cover: multiple must be a positive integer")
  let content = if body == auto {
    v(1fr)
    align(center, text(size: 14pt, sym-cross(colour: cross-colour)))
    v(1fr)
  } else { body }
  // A context that emits only pages is located on the page after the content
  // when the content fills its page, so anchor on a marker in the flow instead.
  [#metadata("revere-back-cover") <revere-back-cover>]
  context {
    let mark = query(selector(<revere-back-cover>).before(here())).last()
    // The back cover will be the page after the marker's; pad before it.
    let cover = mark.location().page() + 1
    let blanks = calc.rem(multiple - calc.rem(cover, multiple), multiple)
    for _ in range(blanks) { page(header: none, footer: none)[] }
  }
  page(header: none, footer: none, content)
}

// =============================================================================
// TITLE PAGE
// =============================================================================

/// Title page for a ceremony of one or two people.
/// lead: the line above the names. Override it for another rite or language.
/// person-2: none prints a single name.
/// conjunction: the word between two names.
#let title-page(
  person-1,
  person-2,
  date,
  venue,
  city,
  lead: "The Marriage of",
  conjunction: "and",
  cross-colour: rubric-red,
) = {
  set page(header: none, footer: none)
  v(25%)
  align(center)[
    #text(size: 14pt)[#sym-cross(colour: cross-colour)]
    #v(12pt)
    #text(size: 11pt, style: "italic")[#lead]
    #v(6pt)
    #text(size: 14pt)[#smallcaps(person-1)]
    #if person-2 != none {
      v(2pt)
      text(size: 10pt, style: "italic")[#conjunction]
      v(2pt)
      text(size: 14pt)[#smallcaps(person-2)]
    }
    #v(24pt)
    #text(size: 11pt)[#date]
    #v(12pt)
    #text(size: 10pt, style: "italic")[#venue]
    #v(4pt)
    #text(size: 10pt)[#smallcaps(city)]
  ]
}

/// Generic ceremony title page
#let ceremony-title-page(
  title,
  date,
  venue,
  city,
  subtitle: none,
  cross-colour: rubric-red,
) = {
  set page(header: none, footer: none)
  v(25%)
  align(center)[
    #text(size: 14pt)[#sym-cross(colour: cross-colour)]
    #v(12pt)
    #text(size: 14pt, weight: "bold")[#smallcaps(title)]
    #if subtitle != none {
      v(6pt)
      text(size: 11pt, style: "italic")[#subtitle]
    }
    #v(24pt)
    #text(size: 11pt)[#date]
    #v(12pt)
    #text(size: 10pt, style: "italic")[#venue]
    #v(4pt)
    #text(size: 10pt)[#smallcaps(city)]
  ]
}

// =============================================================================
// PARTICIPANTS PAGE
// =============================================================================

/// Participants listing.
/// Takes an ordered array of groups: ((title: "...", members: "..." or (...)), ...)
#let participants-list(
  groups,
  heading: "Participants",
) = {
  v(12pt)
  align(center)[
    #text(size: 11pt, weight: "bold")[#smallcaps(heading)]
  ]
  v(18pt)

  for group in groups {
    assert(
      "title" in group and "members" in group,
      message: "participants-list: each group needs a title and members",
    )
    align(center)[
      #text(size: 10pt)[#smallcaps(group.title)]
      #v(4pt)
      #if type(group.members) == array {
        for member in group.members {
          [#member]
          linebreak()
        }
      } else {
        group.members
      }
    ]
    v(12pt)
  }
}
