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

// A ladder: one column per actor, one message per row. An actor is a node id
// from data/nodes.csv, which brings its name and the class mark of the map, or
// any other label, which is drawn as a plain box: a patient is not a node.
// The ladder is the picture of a step table, so the two are read together, and
// each message carries the step number the table gives it.
#import "palette.typ": node-class

#let ladder-nodes = csv("../data/nodes.csv").slice(1).map(r => (
  id: r.at(0), name: r.at(1), class: r.at(2),
))

// An id gives its node; anything else is a plain actor.
#let actor-info(a) = {
  let n = ladder-nodes.find(n => n.id == a)
  if n == none { (label: a, class: none) }
  else { (label: n.id + " " + n.name, class: n.class) }
}

#let ladder(
  actors: (),
  steps: (),
  width: 15.4,
  head-h: 1.0,
  row: 0.72,
  size: 6.5pt,
  label-size: 6.5pt,
  foot: false,
) = {
  import cetz.draw: *
  let n = calc.max(actors.len(), 1)
  // A box hugs its text until the columns get too many for the width.
  let box-w = calc.min(3.1, width / n * 0.92)
  let col = (width - box-w) / calc.max(n - 1, 1)
  let xs = range(actors.len()).map(i => box-w / 2 + i * col)
  let at-id(id) = xs.at(actors.position(a => a == id))
  let first = -1.35
  let last = first - (calc.max(steps.len(), 1) - 1) * row
  let foot-y = last - 0.8

  let actor-box(id, top) = {
    let info = actor-info(id)
    let c = if info.class == none { none } else { node-class.at(info.class) }
    let mid = at-id(id)
    rect((mid - box-w / 2, top), (mid + box-w / 2, top - head-h), radius: 0.06,
      fill: if c == none { white } else { rgb(c.fill) },
      stroke: if c == none { 0.5pt } else {
        (paint: black, thickness: c.thick, dash: if c.dash { (1.5pt, 1pt) } else { "solid" })
      })
    content((mid, top - head-h / 2), block(width: (box-w - 0.20) * 1cm,
      align(center, text(size: size, weight: "bold",
        fill: if c != none and c.font == "white" { white } else { black })[#info.label])))
  }

  cetz.canvas(length: 1cm, {
    for i in range(actors.len()) {
      line((xs.at(i), -head-h), (xs.at(i), if foot { foot-y } else { last - 0.30 }),
        stroke: (paint: luma(140), thickness: 0.4pt, dash: "dashed"))
    }
    for (k, (num, from, to, what)) in steps.enumerate() {
      let y = first - k * row
      let a = at-id(from)
      let b = at-id(to)
      line((a, y), (b, y), stroke: 0.5pt, mark: (end: ">", scale: 0.45))
      content(((a + b) / 2, y + 0.15), text(size: label-size)[#num #what])
    }
    for id in actors {
      actor-box(id, 0.0)
      if foot { actor-box(id, foot-y) }
    }
  })
}
