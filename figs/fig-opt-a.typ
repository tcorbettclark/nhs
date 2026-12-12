// Figure: approach A, the NRL pointer and the document fetch.
// The App asks the NRL for pointers, then fetches the document from the trust.
#import "lib.typ": ladder

#let rows = (
  (1, "P2", "I3", "query by NHS number"),
  (2, "I3", "P2", "document pointers"),
  (3, "P2", "S2", "fetch document"),
  (4, "S2", "P2", "document"),
)

#let fig = ladder(
  actors: ("P2", "I3", "S2"),
  steps: rows,
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
