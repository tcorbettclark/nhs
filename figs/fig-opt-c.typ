// Figure: approach C, a broker assembled from services that already run.
// The App keeps the contract it has with the PCA; the PCA asks the shared care
// record that covers the trust, which answers from the trust's EPR.
#import "lib.typ": ladder

#let fig = ladder(
  actors: ("P2", "I2", "Shared care record", "S2"),
  steps: (
    (1, "P2", "I2", "request record"),
    (2, "I2", "Shared care record", "record query"),
    (3, "Shared care record", "S2", "EPR query"),
    (4, "S2", "Shared care record", "the record"),
    (5, "Shared care record", "I2", "the record"),
    (6, "I2", "P2", "the record with provenance"),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
