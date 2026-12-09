// Node classes for the map in fig-plumbing and for the activity tables.
//
// One colour per class. The figure wears it as a fill; a table wears it as
// the ink of the node id, because a table cell has no room for a swatch.
// Index and portal are both white in the figure and told apart by the border:
// dashed for an index, heavy for a portal. In a table the ink does that work.
//
// The letter is the class code, so a reader who has the map can tell a store
// from an index without the key, and the code does not collide the way the
// glossary's two-letter type code does (Single letters: S, C, I, T, P, X).
#let node-class = (
  store: (fill: "#1a4d8f", font: "white", pen: "0.6", dash: false, thick: 0.4pt, ink: rgb("#1a4d8f")),
  copy: (fill: "#dbe6f4", font: "black", pen: "0.5", dash: false, thick: 0.4pt, ink: rgb("#2f5d94")),
  index: (fill: "#ffffff", font: "black", pen: "0.5", dash: true, thick: 0.4pt, ink: rgb("#4a4a4a")),
  transfer: (fill: "#e9e9e9", font: "black", pen: "0.5", dash: false, thick: 0.4pt, ink: rgb("#7a6a4f")),
  portal: (fill: "#ffffff", font: "black", pen: "1.2", dash: false, thick: 1.1pt, ink: rgb("#1f6f5c")),
  transaction: (fill: "#e8d9b8", font: "black", pen: "0.5", dash: false, thick: 0.4pt, ink: rgb("#8a5a12")),
)

// The letter in the id. Transaction takes X because transfer has T, and the
// glossary's two-letter codes are not needed here: six classes, six letters.
#let class-code = (
  store: "S",
  copy: "C",
  index: "I",
  transfer: "T",
  portal: "P",
  transaction: "X",
)
