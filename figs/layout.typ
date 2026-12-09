// One fixed layout for the map, shared by the full drawing and by the
// mini-map at the head of an activity. A mini-map is useful only if its
// geometry matches the drawing it shrinks, so the positions live here and
// both read them.
//
// The layout is a grid by class, one column per class in the order a record
// travels: a store holds it, a transfer moves it, a copy keeps part of it
// nationally, an index points at it, a portal shows it, a transaction keeps
// one kind of it. Rows within a class follow data/nodes.csv.
#import "palette.typ": node-class

#let class-order = ("store", "transfer", "copy", "index", "portal", "transaction")

#let nodes = csv("../data/nodes.csv").slice(1).map(r => (
  id: r.at(0), name: r.at(1), class: r.at(2),
))

// x by class column, y by position within the column. The canvas is 8.4 by
// 3.6 centimetres: half a text block wide, so an activity can hold one
// without starting a new page.
#let col-x = (store: 0.72, transfer: 2.24, copy: 3.76, index: 5.28, portal: 6.80, transaction: 8.32)
#let row-y = (3.34, 2.58, 1.82)

#let node-pos = {
  let out = (:)
  for (col, cls) in class-order.enumerate() {
    let in-class = nodes.filter(n => n.class == cls)
    for (row, n) in in-class.enumerate() {
      out.insert(n.id, (col-x.at(cls), row-y.at(row)))
    }
  }
  out
}
