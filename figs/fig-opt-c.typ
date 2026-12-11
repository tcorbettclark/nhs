// Figure: approach C, a broker in front of trust systems.
// The App calls the broker; the broker calls the trust and returns the answer.
// The broker holds no clinical record, so there is no copy in this route.
#import "lib.typ": ladder

#let fig = ladder(
  actors: ("P2", "Trust Connect", "S2"),
  steps: (
    (1, "P2", "Trust Connect", "request record"),
    (2, "Trust Connect", "S2", "FHIR query"),
    (3, "S2", "Trust Connect", "record"),
    (4, "Trust Connect", "P2", "record"),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
