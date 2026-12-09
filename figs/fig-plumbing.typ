// Figure: stores, copies, indexes, transfers and portals.
// The node class decides the fill, the border weight and the dash pattern.
#import "@preview/diagraph:0.3.8": render

#let class = (
  store: (fill: "#1a4d8f", font: "white", pen: "0.6", dash: false, thick: 0.4pt),
  copy: (fill: "#dbe6f4", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
  index: (fill: "#ffffff", font: "black", pen: "0.5", dash: true, thick: 0.4pt),
  transfer: (fill: "#e9e9e9", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
  portal: (fill: "#ffffff", font: "black", pen: "1.2", dash: false, thick: 1.1pt),
  transaction: (fill: "#e8d9b8", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
)

#let node(id, label, kind) = {
  let c = class.at(kind)
  let style = if c.dash { "rounded,filled,dashed" } else { "rounded,filled" }
  (
    "  " + id + " [label=\"" + label + "\", fillcolor=\"" + c.fill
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
  node("gp", "GP system\\n(store)", "store"),
  node("scr", "SCR\\n(copy)", "copy"),
  node("eps", "EPS\\n(copy)", "copy"),
  node("mesh", "MESH\\n(transfer)", "transfer"),
  node("im1", "IM1 / GP Connect\\n(transfer)", "transfer"),
  node("pds", "PDS\\n(index)", "index"),
  node("pca", "PCA\\n(index)", "index"),
  node("nrl", "NRL\\n(index)", "index"),
  node("ncrs", "NCRS\\n(portal)", "portal"),
  node("app", "NHS App\\n(portal)", "portal"),
  node("trust", "Trust EPR\\n(store)", "store"),
  node("pharm", "Pharmacy system\\n(transaction)", "transaction"),
  node("ers", "e-RS\\n(transaction)", "transaction"),
  node("tportal", "Trust portal\\n(portal)", "portal"),
  node("ooh", "111, out of hours\\n(transaction)", "transaction"),
  "  gp -> scr [label=\"upload\"]",
  "  gp -> eps [label=\"prescribe\"]",
  "  gp -> pds [label=\"register\"]",
  "  pds -> gp [label=\"identity\"]",
  "  gp -> mesh [label=\"GP2GP\"]",
  "  mesh -> gp [label=\"discharge, results\"]",
  "  im1 -> app [label=\"read\"]",
  "  app -> im1 [label=\"write\"]",
  "  im1 -> gp [label=\"queries\"]",
  "  eps -> app [label=\"status\"]",
  "  pds -> app [label=\"demographics\"]",
  "  pca -> app [label=\"appointments\"]",
  "  nrl -> app [label=\"pointers\"]",
  "  eps -> pharm [label=\"dispense\"]",
  "  trust -> mesh [label=\"discharge\"]",
  "  trust -> nrl [label=\"pointer\"]",
  "  trust -> pca [label=\"slots\"]",
  "  pca -> trust [label=\"booking\"]",
  "  ers -> pca [label=\"referrals\"]",
  "  mesh -> pds [label=\"trace request\"]",
  "  pds -> mesh [label=\"reply\"]",
  "  app -> tportal [style=dotted, arrowhead=none, label=\"link\"]",
  "  trust -> tportal [label=\"documents\"]",
  "  scr -> ooh [label=\"summary\"]",
  "  scr -> ncrs [label=\"summary\"]",
  "  scr -> tportal [label=\"summary\"]",
  "  ncrs -> pds [label=\"birth notification\"]",
  "}",
).join("\n")

#let swatch(kind, name) = {
  let c = class.at(kind)
  grid(
    columns: (11pt, 1fr),
    column-gutter: 4pt,
    align: horizon,
    box(
      width: 11pt,
      height: 8pt,
      fill: rgb(c.fill),
      stroke: (paint: black, thickness: c.thick, dash: if c.dash { (1.5pt, 1pt) } else { "solid" }),
    ),
    text(size: 7.5pt)[#name],
  )
}

#let fig = block(width: 100%)[
  #render(dot, width: 100%)
  #v(6pt)
  #grid(
    columns: (1fr,) * 6,
    column-gutter: 8pt,
    swatch("store", [store]), swatch("copy", [copy]), swatch("index", [index]),
    swatch("transfer", [transfer]), swatch("portal", [portal]), swatch("transaction", [transaction]),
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
