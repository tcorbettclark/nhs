// Figure: approach B, MESH to the practice and the GP record.
// The trust sends to the practice; the App reads the filed document from the
// GP record. MESH is transport, not a patient-facing endpoint.
#import "lib.typ": ladder

#let fig = ladder(
  actors: ("S2", "T1", "S1", "P2"),
  steps: (
    (1, "S2", "T1", "send document"),
    (2, "T1", "S1", "collect and file"),
    (3, "P2", "S1", "read document"),
    (4, "S1", "P2", "document"),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
