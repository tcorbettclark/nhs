// Figure conventions for the NHS note.
//
// A connector carries two facts, so two marks carry them:
//   - a dot at the end that asks first;
//   - an arrowhead in the middle for the direction the data travels.
// Dotted means a link is opened and nothing passes through the reader's side.
// A pair of connectors means a read and a write.

#import "@preview/cetz:0.4.2"

#let ink = black
#let accent = rgb("#1a4d8f")
#let panel = rgb("#eef2f7")
#let note-ink = luma(70)

#let connector(a, b, initiator: "a", flow: "a", dotted: false) = {
  import cetz.draw: *
  let stroke = if dotted { (paint: ink, dash: "dotted") } else { 0.5pt }
  // p -> q is the direction the data travels
  let (p, q) = if flow == "a" { (b, a) } else { (a, b) }
  let m = (p.at(0) + (q.at(0) - p.at(0)) * 0.5, p.at(1) + (q.at(1) - p.at(1)) * 0.5)
  if dotted {
    line(p, q, stroke: stroke)
  } else {
    line(p, m, stroke: stroke, mark: (end: ">", scale: 0.55))
    line(m, q, stroke: stroke)
  }
  // The dot sits in the gap between the boxes, so the offset points from the
  // initiating end towards the other end, whichever way the line runs.
  let dir = if b.at(0) > a.at(0) { 1 } else { -1 }
  let d = if initiator == "a" { (a.at(0) + 0.09 * dir, a.at(1)) } else { (b.at(0) - 0.09 * dir, b.at(1)) }
  circle(d, radius: 0.05, fill: ink, stroke: none)
}

#let box(x0, x1, y, h, title, note: none, filled: false) = {
  import cetz.draw: *
  rect((x0, y - h / 2), (x1, y + h / 2), radius: 0.06,
    fill: if filled { panel } else { white }, stroke: 0.4pt)
  let cx = (x0 + x1) / 2
  if note == none {
    content((cx, y), text(size: 7.5pt)[#title])
  } else {
    content((cx, y + h * 0.17), text(size: 7.5pt)[#title])
    content((cx, y - h * 0.20), text(size: 7pt, fill: note-ink)[#note])
  }
}

#let legend(y, x0) = {
  import cetz.draw: *
  let w = 1.3
  let tx = x0 + w + 0.35
  circle((x0, y), radius: 0.05, fill: ink, stroke: none)
  content((tx, y), anchor: "west", text(size: 7pt)[initiating entity])
  line((x0, y - 0.45), (x0 + w / 2, y - 0.45), mark: (end: ">", scale: 0.55))
  line((x0 + w / 2, y - 0.45), (x0 + w, y - 0.45))
  content((tx, y - 0.45), anchor: "west", text(size: 7pt)[data flow])
  line((x0, y - 0.9), (x0 + w, y - 0.9), stroke: (paint: ink, dash: "dotted"))
  content((tx, y - 0.9), anchor: "west", text(size: 7pt)[open a link (contents not visible to the App)])
}

// Lanes: one row per route. `span` merges the gate and source columns into one
// panel. `read` and `write` draw the pair; `push` reverses both hops; `link`
// draws a dotted hop with no arrow.
#let arch(
  left: none,
  lanes: (),
  // Column widths follow the longest label in each: the gate column holds
  // "Patient Care Aggregator" at 2.6cm, the source column holds "PDS, EPS,
  // NHS Blood and Transplant" at 4.0cm, so the slack is shared rather than
  // leaving one label touching its border.
  cols: (2.4, 3.6, 4.6),
  lead: 1.3,
  h: 1.0,
  gap: 0.9,
  key: true,
) = {
  import cetz.draw: *

  let pad = 0.2
  let w0 = cols.at(0)
  let w1 = cols.at(1)
  let w2 = cols.at(2)
  let ax0 = pad
  let ax1 = pad + w0
  let gx0 = ax1 + lead
  let gx1 = gx0 + w1
  let sx0 = gx1 + lead
  let sx1 = sx0 + w2

  let pitch = h + gap
  let y(i) = -i * pitch

  cetz.canvas(length: 1cm, {
    if left != none {
      let yc = y((lanes.len() - 1) / 2)
      let half = ((lanes.len() - 1) * pitch + h) / 2
      rect((ax0, yc + half), (ax1, yc - half), radius: 0.08, fill: accent, stroke: none)
      content(((ax0 + ax1) / 2, yc + 0.12),
        text(fill: white, weight: "bold", size: 9pt)[#left.title])
      if left.at("note", default: none) != none {
        content(((ax0 + ax1) / 2, yc - 0.3),
          text(fill: white, size: 6.5pt)[#left.note])
      }
    }

    for (i, ln) in lanes.enumerate() {
      let yy = y(i)
      if ln.at("span", default: false) {
        box(gx0, sx1, yy, h, ln.gate, note: ln.at("note", default: none), filled: true)
      } else {
        box(gx0, gx1, yy, h, ln.gate, note: ln.at("note", default: none), filled: true)
        if ln.at("source", default: none) != none {
          box(sx0, sx1, yy, h, ln.source, filled: false)
        }
      }

      let push = ln.at("push", default: false)
      let link = ln.at("link", default: false)
      let read = ln.at("read", default: not push and not link)
      let write = ln.at("write", default: false)

      if link {
        connector((ax1, yy), (gx0, yy), flow: "b", dotted: true)
      } else if push {
        connector((ax1, yy), (gx0, yy), initiator: "b")
        if ln.at("source", default: none) != none {
          connector((sx0, yy), (gx1, yy), initiator: "a", flow: "b")
        }
      } else {
        if read and write {
          connector((ax1, yy + 0.16), (gx0, yy + 0.16))
          connector((ax1, yy - 0.16), (gx0, yy - 0.16), flow: "b")
        } else if read {
          connector((ax1, yy), (gx0, yy))
        }
        if ln.at("source", default: none) != none {
          connector((gx1, yy), (sx0, yy))
        }
      }
    }

    if key {
      legend(y(lanes.len() - 1) - h / 2 - 1.3, gx0)
    }
  })
}

// A ladder: one column per actor, one message per row. The actor's header is
// the class mark of its node on the map, so a reader with the map's key can
// tell a store from a portal here without a second key. Ids and names come from
// data/nodes.csv, so the ladder and the step tables cannot disagree.
#import "palette.typ": node-class

#let ladder-nodes = csv("../data/nodes.csv").slice(1).map(r => (
  id: r.at(0), name: r.at(1), class: r.at(2),
))

#let ladder-node(id) = {
  let n = ladder-nodes.find(n => n.id == id)
  assert(n != none, message: "ladder: no node " + id + " in data/nodes.csv")
  n
}

#let ladder(
  actors: (),
  steps: (),
  foot: false,
  col: 3.5,
  box-w: 3.1,
  box-h: 0.78,
  row: 0.78,
  size: 8pt,
  label-size: 7pt,
) = {
  import cetz.draw: *
  let xs = range(actors.len()).map(i => box-w / 2 + 0.05 + i * col)
  let first = -1.25
  let last = first - (calc.max(steps.len(), 1) - 1) * row
  let foot-y = last - 0.75

  // The header box is the mark: the class fill and the class border.
  let actor-box(id, top) = {
    let n = ladder-node(id)
    let c = node-class.at(n.class)
    let mid = xs.at(actors.position(x => x == id))
    rect((mid - box-w / 2, top), (mid + box-w / 2, top - box-h), radius: 0.06,
      fill: rgb(c.fill),
      stroke: (paint: black, thickness: c.thick,
        dash: if c.dash { (1.5pt, 1pt) } else { "solid" }))
    content((mid, top - box-h / 2),
      text(size: size, weight: "bold",
        fill: if c.font == "white" { white } else { black })[#n.id #n.name])
  }

  cetz.canvas(length: 1cm, {
    for i in range(actors.len()) {
      line((xs.at(i), -box-h), (xs.at(i), if foot { foot-y } else { last - 0.30 }),
        stroke: (paint: luma(140), thickness: 0.4pt, dash: "dashed"))
    }
    for (k, (from, to, what)) in steps.enumerate() {
      let y = first - k * row
      let a = xs.at(actors.position(x => x == from))
      let b = xs.at(actors.position(x => x == to))
      line((a, y), (b, y), stroke: 0.5pt, mark: (end: ">", scale: 0.45))
      content(((a + b) / 2, y + 0.16), text(size: label-size)[#what])
    }
    for id in actors {
      actor-box(id, 0.0)
      if foot { actor-box(id, foot-y) }
    }
  })
}
