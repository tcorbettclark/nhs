// Figure: the largest EPR deployments, read from the same table as section 4.
#import "@preview/primaviz:0.12.1": bar-chart
#let rows = csv("../data/epr.csv")
#let body = rows.slice(1).filter(r => r.at(0) != "Total" and r.at(0) != "No EPR")
#let sorted = body.map(r => (r.at(0), int(r.at(2)))).filter(p => p.at(1) > 0)
#let top = sorted.sorted(key: p => -p.at(1)).slice(0, 9)
#let fig = bar-chart(
  (labels: top.map(p => p.at(0)), values: top.map(p => p.at(1))),
  width: 360pt,
  height: 175pt,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 14cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
