// src/lib/selu-cv.typ

// This is a custom template based on https://typst.app/universe/package/basic-resume

// Additions:
// - Ability to include promotion within the same institution by #institution \ #role.
// - Multilingual support: lang-settings holds every language-dependent setting, so each language can be localized in one place.
// - Japanese localization.
// - Hyphenated compounds are never broken across lines in English.
// - Footer with the title, a source reference, and the page number (title and source params).
// - Grey secondary text (dates, footer), and weight-only hierarchy with no italics, since CJK fonts have none.
//
// Changes:
// - Fonts are set per language in lang-settings, in place of the font param.
// - A4 paper by default, and accent-color takes a color, not a hex string.
// - Hyphenation is off.
//
// Deletions:
// - Mentions of orcid, and therefore the need to import science icon pack
// - Pronouns
// - Two by two component is dropped in favor of one by two joined with linebreaks
// - Simplification of section components primitives. There's only #institution, #role, and #certification now


#let inline-separator = "  |  "

// Grey for secondary text: dates and the footer.
// Defined before resume(), which uses it for the footer.
#let muted-color = luma(100)

// Every language-dependent setting lives here.
#let lang-settings(lang) = if lang == "ja" {
  (
    // Noto Sans CJK JP is Adobe's Source Han Sans under Google's name.
    // Its Latin glyphs are scaled-up Source Sans 3, not Noto Sans.
    // https://en.wikipedia.org/wiki/Source_Han_Sans
    // Listing Source Sans 3 first keeps Latin at its native scale, the same as in English.
    // Glyphs it lacks (kana, kanji, full-width punctuation) fall back to Noto Sans CJK JP.
    font: ("Source Sans 3", "Noto Sans CJK JP"),
    // Japanese can break between almost any two characters, so justified lines stay evenly spaced.
    justify: true,
    // A box is not text, so Typst drops its automatic Japanese-Latin spacing around a boxed
    // compound ("をEnd-to-End設計"). Keep the spacing and accept a rare break at a hyphen.
    box-compounds: false,
    comma: "、",
  )
} else {
  (
    // The same stack as Japanese, so both resumes look alike.
    font: ("Source Sans 3", "Noto Sans CJK JP"),
    // English cannot hyphenate here (hyphenate: false, compounds boxed below), so justifying
    // it squeezes and stretches word gaps unevenly.
    justify: false,
    box-compounds: true,
    comma: ", ",
  )
}

#let resume(
  author: "",
  // PDF metadata title. Defaults to "<author>'s Resume".
  title: "",
  author-position: left,
  personal-info-position: left,
  location: "",
  email: "",
  github: "",
  linkedin: "",
  phone: "",
  personal-site: "",
  accent-color: black,
  paper: "a4",
  author-font-size: 20pt,
  font-size: 10pt,
  lang: "en",
  // Shown in the center of the footer.
  source: "",
  body,
) = {
  let title = if title == "" { author + "'s Resume" } else { title }

  let settings = lang-settings(lang)

  // Sets document metadata
  set document(author: author, title: title)

  // Document-wide formatting, including font and margins
  set text(
    font: settings.font,
    fallback: false,
    size: font-size,
    lang: lang,
    // Disable ligatures so ATS systems do not get confused when parsing fonts.
    ligatures: false,
    hyphenate: false,
  )

  // Recommended to have 0.5in margin on all sides
  set page(
    margin: 0.5in,
    paper: paper,
    // Title, source reference, and page number, e.g.
    // "Gregorius Bryan's Resume    https://github.com/selubi/resume/tree/1a2b3c4    1 / 2"
    // Equal side columns keep the middle centered on the page, however wide the title is.
    // Plain text, not a link: footers are PDF artifacts, and PDF/UA-1 forbids links in artifacts.
    footer: context {
      set text(size: 8pt, fill: muted-color)
      grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        title, source, counter(page).display("1 / 1", both: true),
      )
    },
  )

  // Never break lines inside hyphenated compounds (on-premises, co-owner, Bare-Metal-as-a-Service).
  // Text extractors join line-ending hyphens as if they were soft hyphenation, corrupting the word.
  // Only where settings.box-compounds is set.
  show regex("[A-Za-z0-9]+(-[A-Za-z0-9]+)+"): it => if settings.box-compounds { box(it) } else { it }

  // Small caps for section titles
  show heading.where(level: 2): it => [
    #pad(top: 0pt, bottom: -10pt, [#smallcaps(it.body)])
    #line(length: 100%, stroke: 1pt)
  ]

  // Accent Color Styling
  show heading: set text(fill: accent-color)
  show link: it => underline(text(fill: accent-color, it))

  // Name will be aligned left, bold and big
  show heading.where(level: 1): it => [
    #set align(author-position)
    #set text(
      weight: 700,
      size: author-font-size,
    )
    #pad(it.body)
  ]

  // Level 1 Heading
  [= #(author)]

  // Personal Info Helper
  let contact-item(value, link-type: "") = {
    if value != "" {
      if link-type != "" {
        link(link-type + value, value)
      } else {
        value
      }
    }
  }

  // Personal Info
  pad(
    top: 0.25em,
    align(personal-info-position)[
      #{
        let items = (
          contact-item(phone, link-type: "tel:"),
          contact-item(location),
          contact-item(email, link-type: "mailto:"),
          contact-item(github, link-type: "https://"),
          contact-item(linkedin, link-type: "https://"),
          contact-item(personal-site, link-type: "https://"),
        )
        items.filter(x => x != none).join(inline-separator)
      }
    ],
  )

  // Main body.
  set par(justify: settings.justify)

  body
}

// Generic one by two component for resume
#let generic-one-by-two(left: "", right: "") = left + h(1fr) + right

// Section components below
// Hierarchy uses weight and color only, never italics: CJK fonts have no italic,
// so emph() renders identically to regular text in the Japanese resume.
// Dates are grey (muted-color) to set them apart from the location on the line above them.

#let institution(institution: "", location: "") = generic-one-by-two(
  left: text(weight: "bold", institution),
  right: text(weight: "medium", location),
)

// Weights step down: institution bold (700), role semibold (600), location medium (500), bullets regular (400).
#let role(role: "", dates: "") = generic-one-by-two(
  left: text(weight: "semibold", role),
  right: text(fill: muted-color, dates),
)

#let certification(name: "", issuer: "", date: "") = generic-one-by-two(
  left: context [*#name*#lang-settings(text.lang).comma#issuer],
  right: text(fill: muted-color, date),
)
