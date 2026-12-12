// Figure: approach C, the route through a regional shared care record.
// The shared care record holds a copy of the trust's data; the PCA reads that
// copy when a request is made, so freshness is the record's, not the trust's.
#import "lib.typ": ladder

#let rows = (
  (1, "S2", "Shared care record", "copy of the record"),
  (2, "P2", "I2", "request record"),
  (3, "I2", "Shared care record", "read the copy"),
  (4, "Shared care record", "I2", "the record"),
  (5, "I2", "P2", "the record with provenance"),
)

#let fig = ladder(
  actors: ("P2", "I2", "Shared care record", "S2"),
  steps: rows,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
