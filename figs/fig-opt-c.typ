// Figure: approach C, a national copy fed by trusts and read by the App.
// The source remains the holder; the copy carries provenance.
#import "lib.typ": ladder

#let fig = ladder(
  actors: ("S2", "National copy", "P2"),
  steps: (
    (1, "S2", "National copy", "feed document"),
    (2, "P2", "National copy", "read"),
    (3, "National copy", "P2", "record with provenance"),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
