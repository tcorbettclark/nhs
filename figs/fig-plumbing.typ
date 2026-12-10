// Figure: stores, copies, indexes, transfers, and portals.
// The node class decides the fill, the border weight and the dash pattern.
// Node ids and names come from data/nodes.csv, so the figure, the tables in
// Routine activities and the check that compares them read one source.
#import "@preview/diagraph:0.3.8": render
#import "palette.typ": node-class, class-swatch

// The HTML edition has no drawings, so it carries the edges as a table.
#let html-target = sys.inputs.at("target", default: "paged") == "html"

#let nodes = csv("../data/nodes.csv").slice(1).map(r => (
  id: r.at(0),
  name: r.at(1),
  class: r.at(2),
))

#let node(id) = {
  let n = nodes.find(n => n.id == id)
  assert(n != none, message: "fig-plumbing: no node " + id + " in data/nodes.csv")
  let c = node-class.at(n.class)
  let style = if c.dash { "rounded,filled,dashed" } else { "rounded,filled" }
  (
    "  " + n.id + " [label=\"" + n.id + "\\n" + n.name + "\", fillcolor=\"" + c.fill
      + "\", fontcolor=\"" + c.font + "\", style=\"" + style
      + "\", penwidth=" + c.pen + "]"
  )
}

#let edges = (
  ("S1", "C1", "upload", false),
  ("S1", "C2", "prescribe", false),
  ("S1", "I1", "register", false),
  ("I1", "S1", "identity", false),
  ("S1", "T1", "GP2GP", false),
  ("T1", "S1", "discharge, results", false),
  ("T2", "P2", "read", false),
  ("P2", "T2", "write", false),
  ("T2", "S1", "queries", false),
  ("C2", "P2", "status", false),
  ("I1", "P2", "demographics", false),
  ("I2", "P2", "appointments", false),
  ("I3", "P2", "pointers", false),
  ("C2", "X1", "dispense", false),
  ("S2", "T1", "discharge", false),
  ("S2", "I3", "pointer", false),
  ("S2", "I2", "slots", false),
  ("I2", "S2", "booking", false),
  ("X2", "I2", "referrals", false),
  ("T1", "I1", "trace request", false),
  ("I1", "T1", "reply", false),
  ("P2", "P3", "link", true),
  ("S2", "P3", "documents", false),
  ("C1", "X3", "summary", false),
  ("T2", "X3", "entries", false),
  ("C1", "P1", "summary", false),
  ("I1", "P1", "demographics", false),
  ("C1", "P3", "summary", false),
  ("P1", "I1", "birth notification", false),
)

#let edge-line(e) = {
  let style = if e.at(3) { "style=dotted, arrowhead=none, " } else { "" }
  let label = "label=\"" + e.at(2) + "\""
  "  " + e.at(0) + " -> " + e.at(1) + " [" + style + label + "]"
}

#let dot = (
  "digraph {",
  "  rankdir=TB",
  "  nodesep=0.22",
  "  ranksep=0.36",
  "  graph [fontname=\"Libertinus Serif\", pad=0.12]",
  "  node [shape=box, fontname=\"Libertinus Serif\", fontsize=9, margin=0.07, style=\"rounded,filled\"]",
  "  edge [penwidth=0.6, arrowhead=normal, fontname=\"Libertinus Serif\", fontsize=8]",
  node("S1"),
  node("C1"),
  node("C2"),
  node("T1"),
  node("T2"),
  node("I1"),
  node("I2"),
  node("I3"),
  node("P1"),
  node("P2"),
  node("S2"),
  node("X1"),
  node("X2"),
  node("P3"),
  node("X3"),
  ..edges.map(edge-line),
  "}",
).join("\n")

// The key: the mark, then the class it stands for, close together. The row is
// centred as a whole, so the gaps between entries stay even.
#let swatch(kind, name) = {
  grid(
    columns: (auto, auto),
    column-gutter: 4pt,
    align: horizon,
    class-swatch(kind),
    text(size: 7.5pt)[#name],
  )
}

#let fig = if html-target {
  table(columns: (auto, auto, auto), table.header([From], [To], [Carries]),
    ..edges.map(e => ([#e.at(0)], [#e.at(1)], [#e.at(2)])).flatten())
} else { block(width: 100%)[
  #render(dot, width: 100%)
  #v(6pt)
  #align(center, grid(
    columns: (auto,) * 6,
    column-gutter: 26pt,
    swatch("store", "store"), swatch("copy", "copy"), swatch("index", "index"),
    swatch("transfer", "transfer"), swatch("portal", "portal"), swatch("transaction", "transaction"),
  ))
  #v(3pt)
  #text(size: 7.5pt, style: "italic")[
    Not shown: the rest of a trust's systems, community and mental health
    records, and the App's other integrations.
  ]
] }

#set page(width: 13.6cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
