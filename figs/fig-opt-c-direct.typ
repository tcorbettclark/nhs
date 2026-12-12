// Figure: approach C, the direct route to a trust in no shared care record.
// The PCA holds a locator for the trust and reads the EPR at the time of the
// request, so the data comes from the source.
#import "lib.typ": ladder

#let rows = (
  (1, "P2", "I2", "request record"),
  (2, "I2", "S2", "record query"),
  (3, "S2", "I2", "the record"),
  (4, "I2", "P2", "the record with provenance"),
)

#let fig = ladder(
  actors: ("P2", "I2", "S2"),
  steps: rows,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
