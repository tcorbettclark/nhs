// A mini-map: the whole map at a quarter of the size, with the nodes of one
// activity in their class colours and the rest faded. The geometry is
// figs/layout.typ, the same positions the full drawing uses, so a reader who
// has seen the drawing can find a node here without reading its id.
//
// Only the active nodes carry a name; an inactive node shows its id in grey,
// because the reader needs its place rather than its label.
#import "@preview/cetz:0.4.2"
#import "palette.typ": node-class
#import "layout.typ": nodes, node-pos

#let w = 1.10
#let h = 0.52

// A line from one node's centre to another's, stopped short of both boxes and
// carrying the arrowhead at its midpoint so the head is never hidden by a box.
#let hop(a, b) = {
  import cetz.draw: *
  let (ax, ay) = node-pos.at(a)
  let (bx, by) = node-pos.at(b)
  // trim each end to the border of a 0.86 by 0.40 box
  let trim(p, q) = {
    let (dx, dy) = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    let tx = if dx == 0 { calc.inf } else { w / 2 / calc.abs(dx) }
    let ty = if dy == 0 { calc.inf } else { h / 2 / calc.abs(dy) }
    let t = calc.min(tx, ty)
    (p.at(0) + dx * t, p.at(1) + dy * t)
  }
  let p = trim((ax, ay), (bx, by))
  let q = trim((bx, by), (ax, ay))
  let m = ((p.at(0) + q.at(0)) / 2, (p.at(1) + q.at(1)) / 2)
  line(p, m, stroke: 0.45pt, mark: (end: ">", scale: 0.4))
  line(m, q, stroke: 0.45pt)
}

#let minimap(active: (), hops: ()) = {
  import cetz.draw: *
  cetz.canvas(length: 1cm, {
    for (a, b) in hops {
      if a in active and b in active { hop(a, b) }
    }
    for (id, (x, y)) in node-pos {
      let c = node-class.at(nodes.find(n => n.id == id).class)
      let on = id in active
      rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 0.04,
        fill: if on { rgb(c.fill) } else { white },
        stroke: if on { 0.5pt } else { (paint: luma(190), thickness: 0.3pt) })
      content((x, y), text(
        size: 7.5pt,
        weight: if on { "bold" } else { "regular" },
        fill: if on {
          if c.font == "white" { white } else { black }
        } else { luma(150) },
      )[#id])
    }
  })
}

// Standalone preview, one activity.
#set page(width: 9cm, height: auto, margin: 0.3cm)
#set text(font: "Libertinus Serif", size: 8pt)
#minimap(active: ("P2", "T2", "S1", "C2", "X1"))
