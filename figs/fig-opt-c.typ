// Figure: approach C, the route through a regional shared care record.
// The trust feeds the record out of band; the PCA reads the copy it holds when
// a request is made, so freshness is the record's and not the trust's.
#import "lib.typ": ladder

#let fig = ladder(
  actors: ("P2", "I2", "Shared care record", "S2"),
  steps: (
    (1, "S2", "Shared care record", "feed the record"),
    (2, "P2", "I2", "request record"),
    (3, "I2", "Shared care record", "read the copy"),
    (4, "Shared care record", "I2", "the record"),
    (5, "I2", "P2", "the record with provenance"),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
