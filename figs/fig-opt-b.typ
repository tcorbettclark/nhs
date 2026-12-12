// Figure: approach B, MESH to the practice and the GP record.
// The trust sends to MESH; the practice collects the message, reads it and
// files it in the GP record, and the App reads the filed document there.
#import "lib.typ": ladder

#let rows = (
  (1, "S2", "T1", "send document"),
  (2, "T1", "Practice", "collect"),
  (3, "Practice", "S1", "read and file"),
  (4, "P2", "S1", "read document"),
  (5, "S1", "P2", "document"),
)

#let fig = ladder(
  actors: ("S2", "T1", "Practice", "S1", "P2"),
  steps: rows,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
