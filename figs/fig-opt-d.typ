// Figure: approach D, a national copy fed by trusts and shared care records.
// The source remains the holder; the copy carries provenance.
#import "lib.typ": ladder

#let rows = (
  (1, "S2", "National copy", "feed the record"),
  (2, "Shared care record", "National copy", "feed the record"),
  (3, "P2", "National copy", "read"),
  (4, "National copy", "P2", "record with provenance"),
)

#let fig = ladder(
  actors: ("S2", "Shared care record", "National copy", "P2"),
  steps: rows,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
