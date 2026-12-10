// Figure: the two counts the secondary-care prose gives, read from CSVs.
#import "@preview/primaviz:0.12.1": horizontal-bar-chart
#let kinds = csv("../data/epr-kinds.csv").slice(1)
#let types = csv("../data/trust-types.csv").slice(1)
#let html-target = sys.inputs.at("target", default: "paged") == "html"
#let fig = if html-target {
  block[
    #table(columns: (auto, auto), table.header([Kind], [Products]),
      ..kinds.map(r => ([#r.at(0)], [#r.at(1)])).flatten())
    #v(8pt)
    #table(columns: (auto, auto), table.header([Trust type], [Trusts]),
      ..types.map(r => ([#r.at(0)], [#r.at(1)])).flatten())
  ]
} else { grid(
  columns: (1fr, 2fr),
  column-gutter: 16pt,
  align: top,
  horizontal-bar-chart(
    (labels: kinds.map(r => r.at(0)), values: kinds.map(r => int(r.at(1)))),
    width: 120pt,
    height: 80pt,
    title: text(size: 8pt)[EPR products],
  ),
  horizontal-bar-chart(
    (labels: types.map(r => r.at(0)), values: types.map(r => int(r.at(1)))),
    width: 300pt,
    height: 200pt,
    title: text(size: 8pt)[Trusts by organisation type],
  ),
)
}

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 15cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
