// =============================================================================
// HAW Hof – Master Thesis Typst Template
// Based on: https://github.com/christopher-rossbach/haw-hof-bachelor-latex
// =============================================================================

// ---------------------------------------------------------------------------
// Title page builder
// ---------------------------------------------------------------------------
#let titlepage(
  title: "",
  subtitle: "",
  doctype: "Master Thesis",
  university: "Hochschule Hof, University of Applied Sciences",
  faculty: "",
  course: "",
  author: "",
  matrnr: "",
  author-street: "",
  author-number: "",
  author-zip: "",
  author-place: "",
  examiner: "",
  uni-street: "",
  uni-number: "",
  uni-zip: "",
  uni-place: "",
  date: datetime.today(),
  logo: none,
) = {
  set page(numbering: none, margin: (top: 8cm, bottom: 5.5cm, left: 3cm, right: 3cm))
  set text(font: "Times New Roman", size: 12pt)
  set par(leading: 0.5em)

  align(center)[
    // Optional logo
    #if logo != none {
      image(logo, width: 6cm)
      v(1cm)
    }

    #text(size: 16pt, weight: "bold", title)
    #v(0.5cm)
    #text(size: 14pt, weight: "bold", subtitle)
    #v(3cm)
    #text(size: 16pt, weight: "bold", tracking: 2.5pt, upper(doctype))
    #v(0.8cm)
    #text(weight: "bold")[
      #university \
      Faculty #faculty \
      Course #course
    ]
  ]

  v(1fr)

  // Two-column block: examiner on the left, author on the right
  grid(
    columns: (1fr, 1fr),
    align(left, text(weight: "bold")[
      Submitted to \
      #examiner \
      #uni-street #uni-number \
      #uni-zip #uni-place
    ]),
    align(right, text(weight: "bold")[
      Submitted by \
      #author \
      Mtr. Nr.: #matrnr \
      #author-street #author-number \
      #author-zip #author-place
    ]),
  )

  v(1fr)

  align(center, text(weight: "bold")[
    Hof, #date.display("[day].[month].[year]")
  ])

  pagebreak()
}

// ---------------------------------------------------------------------------
// Sperrvermerk (confidentiality notice) – optional
// ---------------------------------------------------------------------------
#let sperrvermerk(
  title: "",
  company: "NKD",
  author: "",
  place: "Hof",
  date: datetime.today(),
) = {
  heading(level: 1, numbering: none, outlined: false)[Confidentiality Notice]

  [
    This thesis, entitled #title, contains confidential data of #company.
    It may only be accessed by the first and second examiners.
    Any publication or reproduction, including in part, is prohibited
    without the explicit permission of #company. This thesis may only be
    made available to the examiners and members of the examination committee.
  ]

  v(2cm)

  [#place, #date.display("[day].[month].[year]")]
  v(1cm)
  line(length: 6cm)
  [#author]

  pagebreak()
}

// ---------------------------------------------------------------------------
// Eidesstattliche Erklärung (statutory declaration)
// ---------------------------------------------------------------------------
#let declaration(
  author: "",
  place: "Hof",
  date: datetime.today(),
) = {
  heading(level: 1, numbering: none, outlined: false)[Statutory Declaration]

  [
    I hereby declare that I have completed this thesis independently and without
    the use of any sources or aids other than those indicated. All passages taken
    either verbatim or in substance from published or unpublished works have been
    clearly identified as such. This thesis has not been submitted, in whole or in
    part, in the same or similar form for any other examination.
  ]

  v(2cm)

  [#place, #date.display("[day].[month].[year]")]
  v(1cm)
  line(length: 6cm)
  [#author]

  pagebreak()
}

// ---------------------------------------------------------------------------
// Main document setup function
// ---------------------------------------------------------------------------
#let thesis(
  // Metadata
  title: "Titel der Masterarbeit",
  subtitle: "",
  doctype: "Masterarbeit",
  author: "Max Mustermann",
  matrnr: "000000",
  date: datetime.today(),
  // University info
  university: "Hochschule für angewandte Wissenschaften Hof",
  faculty: "Informatik",
  course: "Informatik",
  examiner: "Prof. Dr. Muster",
  uni-street: "Alfons-Goppel-Platz",
  uni-number: "1",
  uni-zip: "95028",
  uni-place: "Hof",
  // Author address
  author-street: "Musterstraße",
  author-number: "1",
  author-zip: "95028",
  author-place: "Hof",
  // Options
  logo: none,
  show-sperrvermerk: false,
  company: "Firmenname",
  language: "de",
  bibliography-file: none,
  // Abbreviations: pass a dictionary like ("API": "Application Programming Interface", ...)
  abbreviations: (:),
  // Body
  body,
) = {
  // -- Global document settings -----------------------------------------------
  set document(title: title, author: author)
  set text(font: "TeX Gyre Termes", size: 12pt, lang: language)
  set par(leading: 0.85em, first-line-indent: 0pt, justify: true)
  set heading(numbering: "1.1")

  // Heading styles
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(0.5cm)
    text(size: 16pt, weight: "bold", it)
    v(0.4cm)
  }
  show heading.where(level: 2): it => {
    v(0.4cm)
    text(size: 14pt, weight: "bold", it)
    v(0.3cm)
  }
  show heading.where(level: 3): it => {
    v(0.3cm)
    text(size: 12pt, weight: "bold", it)
    v(0.2cm)
  }

  // Line spacing ~1.3 (like \renewcommand{\baselinestretch}{1.3})
  set par(leading: 0.85em)

  // Code block styling
  show raw.where(block: true): it => {
    set text(size: 10pt)
    block(
      width: 100%,
      inset: 8pt,
      stroke: 0.5pt + luma(180),
      radius: 0pt,
      it,
    )
  }

  // Link styling – black like in the LaTeX template
  show link: set text(fill: black)
  show ref: set text(fill: black)

  // =========================================================================
  // TITLE PAGE
  // =========================================================================
  titlepage(
    title: title,
    subtitle: subtitle,
    doctype: doctype,
    university: university,
    faculty: faculty,
    course: course,
    author: author,
    matrnr: matrnr,
    author-street: author-street,
    author-number: author-number,
    author-zip: author-zip,
    author-place: author-place,
    examiner: examiner,
    uni-street: uni-street,
    uni-number: uni-number,
    uni-zip: uni-zip,
    uni-place: uni-place,
    date: date,
    logo: logo,
  )

  // =========================================================================
  // FRONT MATTER (Roman page numbers, centered header)
  // =========================================================================
  set page(
    paper: "a4",
    margin: (top: 30mm, bottom: 30mm, left: 30mm, right: 25mm),
    numbering: none,
    header: context {
      align(center, counter(page).display("I"))
      v(-10pt)
      line(length: 100%, stroke: 0.5pt)
    },
  )
  counter(page).update(1)

  // Optional Sperrvermerk
  if show-sperrvermerk {
    sperrvermerk(title: title, company: company, author: author, date: date)
  }

  // -- Table of Contents ------------------------------------------------------
  {
    show outline.entry.where(level: 1): it => {
      v(0.3em)
      strong(it)
    }
    outline(title: "Table of Contents", indent: auto, depth: 3)
    pagebreak()
  }

  // -- List of Figures --------------------------------------------------------
  {
    outline(title: "List of Figures", target: figure.where(kind: image))
    pagebreak()
  }

  // -- List of Tables ---------------------------------------------------------
  {
    outline(title: "List of Tables", target: figure.where(kind: table))
    pagebreak()
  }

  // -- List of Code Listings --------------------------------------------------
  {
    outline(title: "List of Code Listings", target: figure.where(kind: raw))
    pagebreak()
  }

  // -- Abbreviations ----------------------------------------------------------
  if abbreviations.len() > 0 {
    heading(level: 1, numbering: none, outlined: false)[Abbreviations]

    // Sort abbreviations alphabetically
    let sorted-keys = abbreviations.keys().sorted()
    for key in sorted-keys {
      grid(
        columns: (4cm, 1fr),
        gutter: 0.4em,
        text(weight: "bold", key), abbreviations.at(key),
      )
    }
    pagebreak()
  }

  // =========================================================================
  // MAIN MATTER (Arabic page numbers)
  // =========================================================================
  set page(
    numbering: none,
    header: context {
      align(center, counter(page).display("1"))
      v(-10pt)
      line(length: 100%, stroke: 0.5pt)
    },
  )
  counter(page).update(1)

  // -- Thesis body content ----------------------------------------------------
  body

  // =========================================================================
  // BACK MATTER
  // =========================================================================

  // -- Bibliography -----------------------------------------------------------
  if bibliography-file != none {
    pagebreak()
    bibliography(bibliography-file, title: "Bibliography", style: "ieee")
  }

  // -- Eidesstattliche Erklärung ---------------------------------------------
  pagebreak()
  declaration(author: author, date: date)
}
