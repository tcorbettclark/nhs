#import "figs/palette.typ": node-class, class-swatch
#import "figs/lib.typ": ladder

// Formatting for the NHS patient-record research note.
// Content lives in nhs-patient-records.typ; bibliography in refs.yml; large tables in data/.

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

// The Markdown edition is built with --input target=html.
#let html-target = sys.inputs.at("target", default: "paged") == "html"

#let report(
  title: "",
  author: "",
  date: "",
  about: none,
  notice: none,
  repo: none,
  description: none,
  keywords: (),
  contents-on-cover: false,
  body,
) = {
  set document(
    title: title,
    author: author,
    description: description,
    keywords: keywords,
  )

  set page(
    paper: "a4",
    margin: (x: 2.1cm, top: 2.0cm, bottom: 2.2cm),
    numbering: "1",
  )

  set text(font: "Libertinus Serif", size: 10pt, lang: "en", hyphenate: true)
  set par(justify: false, leading: 0.6em, spacing: 1.05em)

  set heading(numbering: "1.1.1")
  show heading: set par(justify: false)

  // Gaps are absolute, not em: an em below a heading resolves against the
  // body size, which made headings tighter than the space between paragraphs.
  show heading.where(level: 1): it => block(above: 24pt, below: 10pt)[
    #set text(font: sans, size: 16pt, weight: "bold")
    #it
  ]
  show heading.where(level: 2): it => block(above: 18pt, below: 7pt)[
    #set text(font: sans, size: 12.5pt, weight: "bold")
    #it
  ]
  show heading.where(level: 3): it => block(above: 15pt, below: 6pt)[
    #set text(font: sans, size: 10.5pt, weight: "bold", style: "italic")
    #it
  ]

  show link: set text(fill: rgb("#1a4d8f"))
  set list(indent: 1.4em, body-indent: 0.6em)
  show enum: set par(hanging-indent: 1.4em)

  // Reference lists are conventionally set a little smaller than body text.
  show bibliography: set text(size: 8.5pt)

  // Figures and tables are set off from the prose by more than a paragraph
  // is, because the caption sits on top of the block and the eye needs to
  // see where the previous paragraph ended.
  set figure(gap: 12pt)
  show figure: set block(above: 20pt, below: 16pt)

  // Captions are centred over what they label, table and drawing alike.
  set figure.caption(position: top)
  show figure.caption: set text(size: 8.5pt)
  show figure.caption: set align(center)

  // Tables are allowed to break across pages (the header repeats), otherwise
  // a long table is pushed whole to the next page and strands its caption.
  // The figure is what has to be breakable: setting it on the table alone
  // clips a table taller than the page instead of splitting it.
  // Tables may break; a diagram may not, or the caption can be stranded on
  // one page with the drawing on the next.
  show figure.where(kind: table): set block(breakable: true)
  show table: set block(breakable: true)

  // The HTML edition is the source of the Markdown one: it carries the body
  // only, because the cover and contents are rebuilt as front matter.
  if html-target {
    if about != none {
      about
    }
    body
    return
  }

  // Title page: title, author, date and About. The contents follow on a page
  // of their own, unless `contents-on-cover` places them on the title page.
  v(5em)
  align(center)[
    #text(font: sans, size: 18pt, weight: "bold")[#title]

    #v(2em)
    #text(size: 13pt)[#author]

    #v(0.4em)
    #text(size: 11.5pt, fill: luma(70))[#date]

    #if repo != none {
      v(0.5em)
      text(size: 9pt)[#link(repo)]
    }

    #if notice != none {
      v(0.7em)
      text(size: 9pt, fill: luma(70))[#notice]
    }
  ]
  v(4em)

  // The contents run to a page and a little, so a section gets air above it
  // and its subsections stay tight underneath.
  show outline.entry.where(level: 1): it => block(above: 18pt, it)

  // A cover that carries the contents, for a short note where a contents page
  // of its own is a wasted leaf.
  if contents-on-cover {
    if about != none {
      about
    }
    pagebreak()
    body
    return
  }

  // About carries its own heading and is set on the title page, which then
  // breaks to the contents. A reuse declaration sits under it, passed
  // separately so that About stays a contents list.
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

// Table frame shared by the CSV tables and the glossary.
#let table-frame(header, body, widths, aligns: auto) = {
  table(
    columns: widths,
    // Horizontal alignment only; vertical is always top-aligned, so a short
    // cell does not float in the middle of a tall row.
    align: (col, row) => {
      let a = if aligns == auto { left } else { aligns(col, row) }
      a + top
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
}

// Table from a CSV whose first row is the header. `widths` and `aligns` are
// per-column; the first column is set in bold.
#let datatable(
  path,
  widths,
  caption: none,
  aligns: auto,
  size: 8.5pt,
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
    caption: caption,
    {
      set text(size: size, hyphenate: false)
      table-frame(header, body, widths, aligns: aligns)
    },
  )
}

// Glossary. One row per term in data/glossary.csv: identity only, so the
// prose keeps its own wording and the checker enforces that they agree.
#let gloss-rows = {
  let rows = csv("data/glossary.csv")
  let hdr = rows.first()
  rows.slice(1).map(r => hdr.zip(r).to-dict())
}

#let gl(key) = gloss-rows.find(r => r.term == key)
#let glexp(key) = gl(key).expansion

// Type codes keep the column narrow: "Organisation" is 42.6pt at 8pt but the
// code is under 9pt. Single letters collide (System and Standard both S).
#let gl-type-code = (
  Organisation: "Or",
  Programme: "Pr",
  Service: "Se",
  System: "Sy",
  Interface: "In",
  Standard: "St",
  Terminology: "Te",
  Law: "La",
)

#let gl-title = (
  term: "Term",
  expansion: "Expansion",
  type: "Type",
  what: "What it is",
  pedigree: "Pedigree",
  scope: "Scope",
  cite: "Refs",
)

// A cell that may hyphenate. Tables are set with hyphenation off because they
// hold names and codes; the glossary's prose columns are ordinary English.
#let hyph(body) = block(above: 0pt, below: 0pt, width: 100%, {
  set text(hyphenate: true)
  body
})

#let gl-cell(row, col) = {
  if col == "term" { hyph(strong(row.at(col))) }
  else if col == "cite" {
    let ks = row.at(col).split(";").map(s => s.trim()).filter(s => s != "")
    if ks.len() == 0 { [] } else {
      set text(size: 7.5pt)
      cite(..ks.map(k => label(k)))
    }
  }
  else if col == "type" { gl-type-code.at(row.at(col)) }
  else if col in ("expansion", "term") { row.at(col) }
  else { hyph(row.at(col)) }
}

#let gloss-table(
  rows,
  cols: ("term", "expansion", "what", "pedigree", "scope", "cite"),
  widths: (12%, 20%, 26%, 20%, 18%, 4%),
  caption: none,
) = {
  let head = cols.map(c => gl-title.at(c))
  let body = rows.map(r => cols.map(c => gl-cell(r, c)))
  figure(
    kind: table,
    caption: caption,
    {
      set text(size: 8pt, hyphenate: false)
      table-frame(head, body, widths)
    },
  )
}

// Nodes of the map in figs/fig-plumbing.typ. The ids, names and classes live
// in data/nodes.csv, so the drawing and the tables of Routine activities read
// one source and tools/nodes.py can check that a table names no node the
// drawing lacks.
#let node-rows = csv("data/nodes.csv").slice(1).map(r => (
  id: r.at(0), name: r.at(1), class: r.at(2),
))

#let node-of(id) = {
  let n = node-rows.find(n => n.id == id)
  assert(n != none, message: "no node " + id + " in data/nodes.csv")
  n
}

// A node id wears the mark of its class, so a table refers to the key above
// it by shape rather than by colour: a dark box holds the record, a dashed
// box points at it, a heavy one shows it.
#let node-chip(id) = {
  let n = node-of(id)
  grid(
    columns: (auto, auto),
    column-gutter: 5pt,
    align: horizon,
    class-swatch(n.class, w: 9pt, h: 6.5pt),
    text(font: sans, size: 8pt)[#id],
  )
}

// The class key, one line: the letter in its colour, then the class.


// One row per step: the number, where it starts, where it goes, a short name
// for the hop, what passes, the standard that carries it, and the source. An
// end may be a node id, which is drawn with the class mark of the map, or plain
// words, because a patient is not a node.
//
// The short name is what the ladder draws; the long one is what the table says.
#let is-node(id) = node-rows.find(n => n.id == id) != none

#let node-end(a) = if is-node(a) { node-chip(a) } else { a }

#let activity-table(rows, caption: none, widths: (5%, 11%, 11%, 41%, 17%, 15%)) = {
  let head = ([Step], [From], [To], [What passes], [Standard], [Source])
  let body = rows.map(r => (
    [#r.at(0)],
    node-end(r.at(1)),
    node-end(r.at(2)),
    r.at(4),
    r.at(5),
    r.at(6),
  ))
  figure(kind: table, caption: caption, {
    set text(size: 8.5pt, hyphenate: false)
    table-frame(head, body, widths)
  })
}

// The same rows as a ladder. The actors are the ends in the order a reader
// meets them, and each message carries the short name.
#let activity-ladder(rows, caption: none) = {
  let actors = ()
  for r in rows {
    for a in (r.at(1), r.at(2)) {
      if a not in actors { actors.push(a) }
    }
  }
  let steps = rows.map(r => (r.at(0), r.at(1), r.at(2), r.at(3)))
  figure(ladder(actors: actors, steps: steps), caption: caption)
}

// Caption line that belongs to the table below it.
// A note on the table it follows. The space below is the larger, because the
// next thing is prose and the note belongs to the table.
#let tablenote(body) = block(above: 4pt, below: 8pt)[#text(size: 8.5pt, style: "italic")[#body]]

// Table of terms read from a glossary, with the expansion looked up rather
// than copied. data/categories.csv holds one term per row.
#let termtable(path, widths, caption: none, size: 8.5pt, what: false) = {
  let terms = csv(path).slice(1).map(r => r.at(0))
  let head = if what { ("Term", "Expansion", "What it does") } else { ("Term", "Category") }
  let body = terms.map(t => if what {
    (strong(t), [#glexp(t)], [#gl(t).what])
  } else {
    (strong(t), [#glexp(t)])
  })
  figure(
    kind: table,
    caption: caption,
    {
      set text(size: size, hyphenate: false)
      table-frame(head, body, widths)
    },
  )
}
