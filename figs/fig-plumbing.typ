// Figure: stores, copies, indexes, transfers and portals.
// The node class decides the fill, the border weight and the dash pattern.
// Node ids and names come from data/nodes.csv, so the figure, the tables in
// Routine activities and the check that compares them read one source.
#import "@preview/diagraph:0.3.8": render
#import "palette.typ": node-class, class-code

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
  "  S1 -> C1 [label=\"upload\"]",
  "  S1 -> C2 [label=\"prescribe\"]",
  "  S1 -> I1 [label=\"register\"]",
  "  I1 -> S1 [label=\"identity\"]",
  "  S1 -> T1 [label=\"GP2GP\"]",
  "  T1 -> S1 [label=\"discharge, results\"]",
  "  T2 -> P2 [label=\"read\"]",
  "  P2 -> T2 [label=\"write\"]",
  "  T2 -> S1 [label=\"queries\"]",
  "  C2 -> P2 [label=\"status\"]",
  "  I1 -> P2 [label=\"demographics\"]",
  "  I2 -> P2 [label=\"appointments\"]",
  "  I3 -> P2 [label=\"pointers\"]",
  "  C2 -> X1 [label=\"dispense\"]",
  "  S2 -> T1 [label=\"discharge\"]",
  "  S2 -> I3 [label=\"pointer\"]",
  "  S2 -> I2 [label=\"slots\"]",
  "  I2 -> S2 [label=\"booking\"]",
  "  X2 -> I2 [label=\"referrals\"]",
  "  T1 -> I1 [label=\"trace request\"]",
  "  I1 -> T1 [label=\"reply\"]",
  "  P2 -> P3 [style=dotted, arrowhead=none, label=\"link\"]",
  "  S2 -> P3 [label=\"documents\"]",
  "  C1 -> X3 [label=\"summary\"]",
  "  C1 -> P1 [label=\"summary\"]",
  "  C1 -> P3 [label=\"summary\"]",
  "  P1 -> I1 [label=\"birth notification\"]",
  "}",
).join("\n")

// The class code is the letter the map and the activity tables share. It sits
// inside the swatch, so the key stays one row wide.
#let swatch(kind, name) = {
  let c = node-class.at(kind)
  grid(
    columns: (13pt, 1fr),
    column-gutter: 5pt,
    align: horizon,
    box(
      width: 13pt,
      height: 9pt,
      fill: rgb(c.fill),
      stroke: (paint: black, thickness: c.thick, dash: if c.dash { (1.5pt, 1pt) } else { "solid" }),
      align(center + horizon, text(size: 6pt, weight: "bold", fill: if c.font == "white" { white } else { black })[#class-code.at(kind)]),
    ),
    text(size: 7.5pt)[#name],
  )
}

#let fig = block(width: 100%)[
  #render(dot, width: 100%)
  #v(6pt)
  #grid(
    columns: (1fr,) * 6,
    column-gutter: 6pt,
    swatch("store", "store"), swatch("copy", "copy"), swatch("index", "index"),
    swatch("transfer", "transfer"), swatch("portal", "portal"), swatch("transaction", "transaction"),
  )
  #v(5pt)
  #text(size: 7.5pt, style: "italic")[
    Not shown: the rest of a trust's systems, the message inbox the App
    holds, community and mental health records, and the other services to
    which the App links.
  ]
]

#set page(width: 13.6cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
