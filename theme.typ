// Formatting for the NHS patient-record research note.
// Content lives in main.typ; bibliography in refs.yml; large tables in data/.

// Serif body, sans headings. The contrast separates the navigation layer
// from the reading layer and makes sections easier to scan.
#let sans = ("Helvetica Neue", "Helvetica", "Arial")

#let rule = black

// Typst's cite() takes one key. Several sources support one claim often
// enough that a variadic wrapper is worth having.
#let base-cite = cite
#let cite(..keys) = {
  let ks = keys.pos()
  if ks.len() == 1 { base-cite(ks.first()) }
  else { ks.map(k => base-cite(k)).join([, ]) }
}

#let report(title: "", author: "", date: "", about: none, body) = {
  set document(title: title, author: author)

  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.0cm, bottom: 2.2cm),
    numbering: "1",
  )

  set text(font: "New Computer Modern", size: 9.5pt, lang: "en", hyphenate: true)
  set par(justify: false, leading: 0.6em, spacing: 1.05em)

  set heading(numbering: "1.1.1")
  show heading: set par(justify: false)

  // Gaps are absolute, not em: an em below a heading resolves against the
  // body size, which made headings tighter than the space between paragraphs.
  show heading.where(level: 1): it => block(above: 24pt, below: 10pt)[
    #set text(font: sans, size: 15pt, weight: "bold")
    #it
  ]
  show heading.where(level: 2): it => block(above: 18pt, below: 7pt)[
    #set text(font: sans, size: 11.5pt, weight: "bold")
    #it
  ]
  show heading.where(level: 3): it => block(above: 15pt, below: 6pt)[
    #set text(font: sans, size: 10pt, weight: "bold", style: "italic")
    #it
  ]

  show link: set text(fill: rgb("#1a4d8f"))
  set list(indent: 1.4em, body-indent: 0.6em)
  show enum: set par(hanging-indent: 1.4em)

  // Reference lists are conventionally set a little smaller than body text.
  show bibliography: set text(size: 8.5pt)

  set figure.caption(position: top)
  show figure.caption: set text(size: 8.5pt)
  show figure.caption: set align(left)

  // Tables are allowed to break across pages (the header repeats), otherwise
  // a long table is pushed whole to the next page and strands its caption.
  show table: set block(breakable: true)

  // Title page: title, author, date and About, then the contents on their
  // own page.
  v(5em)
  align(center)[
    #text(font: sans, size: 18pt, weight: "bold")[#title]

    #v(2em)
    #text(size: 13pt)[#author]

    #v(0.4em)
    #text(size: 11.5pt, fill: luma(70))[#date]
  ]
  v(4em)

  // About carries its own heading and is set on the title page, which then
  // breaks to the contents.
  if about != none {
    about
  }
  pagebreak()

  outline(
    title: text(font: sans, size: 13pt, weight: "bold")[Contents],
    depth: 3,
  )
  pagebreak()

  body
}

// Table from a CSV whose first row is the header. `widths` and `aligns` are
// per-column; the first column is set in bold.
#let datatable(
  path,
  widths,
  caption: none,
  aligns: auto,
  size: 8pt,
  bold-first: true,
) = {
  let rows = csv(path)
  let header = rows.first()
  let body = rows.slice(1).map(r => {
    let cells = r.map(c => [#c])
    if bold-first and cells.len() > 0 { cells.at(0) = strong(cells.at(0)) }
    cells
  })

  figure(
    kind: table,
    gap: 7pt,
    caption: caption,
    {
      set text(size: size, hyphenate: false)
      table(
        columns: widths,
        align: if aligns == auto {
          (col, _) => left
        } else {
          aligns
        },
        inset: (x: 4pt, y: 2.5pt),
        fill: (x, y) => if y > 0 and calc.odd(y) { rgb("#0000000c") } else { none },
        stroke: (x, y) => if y == 0 {
          (top: 0.8pt + rule, bottom: 0.5pt + rule)
        } else {
          none
        },
        table.header(..header.map(c => text(weight: "bold")[#c])),
        ..body.flatten(),
      )
    },
  )
}

// Caption line that belongs to the table below it.
#let tablenote(body) = block(above: 0pt, below: 2pt)[#text(size: 8.5pt, style: "italic")[#body]]
