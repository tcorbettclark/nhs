// Node classes for the map in fig-plumbing and for the activity tables.
//
// One mark per class, and shape carries it as much as colour: a store is a
// dark box, a copy a pale one, an index a dashed outline, a transfer grey, a
// portal a heavy white border, a transaction tan. The drawing and every table
// use the same mark, so a reader learns one shape per class.
//
// The letter is the class code, so a reader who has the map can tell a store
// from an index without the key, and the code does not collide the way the
// glossary's two-letter type code does (Single letters: S, C, I, T, P, X).
#let node-class = (
  store: (fill: "#1a4d8f", font: "white", pen: "0.6", dash: false, thick: 0.4pt),
  copy: (fill: "#dbe6f4", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
  index: (fill: "#ffffff", font: "black", pen: "0.5", dash: true, thick: 0.4pt),
  transfer: (fill: "#e9e9e9", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
  portal: (fill: "#ffffff", font: "black", pen: "1.2", dash: false, thick: 1.1pt),
  transaction: (fill: "#e8d9b8", font: "black", pen: "0.5", dash: false, thick: 0.4pt),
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

// The class as a mark: the fill, the border weight and the dash the drawing
// gives it. The figure key, the node key above the activities and every cell
// of a step table use this one box, so a reader learns one shape per class and
// no colour has to carry the meaning alone.
#let class-swatch(kind, w: 10pt, h: 7pt) = {
  let c = node-class.at(kind)
  box(
    width: w,
    height: h,
    fill: rgb(c.fill),
    stroke: (
      paint: black,
      thickness: c.thick,
      dash: if c.dash { (1.5pt, 1pt) } else { "solid" },
    ),
  )
}
