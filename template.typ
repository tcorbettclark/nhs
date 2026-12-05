// Pandoc Typst template for the NHS data research note.
// Portrait A4 only; tables get a smaller font rather than a rotated page.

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

#show heading: set par(justify: false)

#set heading(numbering: none)
#show heading.where(level: 1): it => block(above: 1.4em, below: 0.7em)[
  #set text(size: 15pt, weight: "bold")
  #it
]
#show heading.where(level: 2): it => block(above: 1.2em, below: 0.5em)[
  #set text(size: 11.5pt, weight: "bold")
  #it
]
#show heading.where(level: 3): it => block(above: 1em, below: 0.4em)[
  #set text(size: 10pt, weight: "bold", style: "italic")
  #it
]

#show link: set text(fill: rgb("#1a4d8f"))

// The document title is set on the title page, so suppress its repetition
// as a body heading and as a Contents entry.
#let doctitle = "$if(title)$$title$$endif$"
#show heading.where(level: 1): it => {
  if it.body.text == doctitle { block(height: 0pt, above: 0pt, below: 0pt) } else { it }
}
#show outline.entry.where(level: 1): it => {
  if it.element.body.text.trim() == doctitle { block(height: 0pt, above: 0pt, below: 0pt) } else { it }
}

// Tables: smaller type, hairline rules, tighter insets.
#show table: set text(size: 8pt, hyphenate: false)
#show figure.where(kind: table): set block(breakable: true)
#show table: set block(breakable: true)
#set table(
  inset: (x: 4pt, y: 2.5pt),
  stroke: (x, y) => if y == 0 { (top: 0.8pt + black, bottom: 0.5pt + black) } else { none },
)
#show table.cell.where(y: 0): set text(weight: "bold")

// Reference list: hanging indent so long URLs wrap under the entry.
#set list(indent: 1.4em, body-indent: 0.6em)
#show enum: set par(hanging-indent: 1.4em)

$if(title)$
#v(5em)

#align(center)[
  #text(size: 18pt, weight: "bold")[$title$]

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
#outline(title: [Contents], depth: $toc-depth$)
#pagebreak()
$endif$

$body$
