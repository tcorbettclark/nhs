// Pandoc Typst template for the NHS patient-record research note.
// Portrait A4 throughout; wide tables get a smaller type size, not a
// rotated page.

#set document(
  title: "$if(title)$$title$$endif$",
  author: "$if(author)$$author$$endif$",
)

#set page(
  paper: "a4",
  margin: (x: 2.1cm, top: 2.0cm, bottom: 2.2cm),
  numbering: "1",
)

#set text(
  font: ("New Computer Modern",),
  size: 9.5pt,
  lang: "en",
  hyphenate: true,
)

#set par(justify: false, leading: 0.6em, spacing: 1.05em)

// Serif body, sans headings: the contrast separates the navigation layer
// from the reading layer and makes sections easier to scan.
#let sans = ("Helvetica Neue", "Helvetica", "Arial")

#set heading(numbering: none)
#show heading: set par(justify: false)

#show heading.where(level: 1): it => block(above: 24pt, below: 10pt)[
  #set text(font: sans, size: 15pt, weight: "bold")
  #it
]

#show heading.where(level: 2): it => block(above: 18pt, below: 7pt)[
  #set text(font: sans, size: 11.5pt, weight: "bold")
  #it
]

#show heading.where(level: 3): it => block(above: 15pt, below: 6pt)[
  #set text(font: sans, size: 10pt, weight: "bold", style: "italic")
  #it
]

#show link: set text(fill: rgb("#1a4d8f"))

// Tables: smaller type, hairline rules, tighter insets. Pandoc wraps every
// pipe table in a figure, and figures are unbreakable by default, which
// strands a table (and its caption) at the foot of a page.
#show figure.where(kind: table): set block(breakable: true)
#show table: set block(breakable: true)
#show table: set text(size: 8pt, hyphenate: false)
#set table(
  inset: (x: 4pt, y: 2.5pt),
  stroke: (x, y) => if y == 0 {
    (top: 0.8pt + black, bottom: 0.5pt + black)
  } else {
    none
  },
)
#show table.cell.where(y: 0): set text(weight: "bold")

// Reference list: hanging indent so long URLs wrap under the entry.
#set list(indent: 1.4em, body-indent: 0.6em)
#show enum: set par(hanging-indent: 1.4em)

$if(title)$
#v(5em)

#align(center)[
  #text(font: sans, size: 18pt, weight: "bold")[$title$]

  #v(2em)

  $if(author)$
  #text(size: 13pt)[$author$]
  $endif$

  #v(0.4em)

  $if(date)$
  #text(size: 11.5pt, fill: luma(70))[$date$]
  $endif$
]

#v(4em)
$endif$

$if(toc)$
#outline(
  title: text(font: sans, size: 13pt, weight: "bold")[Contents],
  depth: $toc-depth$,
)
#pagebreak()
$endif$

$body$
