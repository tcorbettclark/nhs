// Figure: an appointment lookup through the Patient Care Aggregator.
// One column per actor; the header carries the actor's node id and the mark of
// its class, as on the map and in the step tables.
#import "lib.typ": ladder
#let fig = ladder(
  actors: ("P2", "I2", "X2", "S2"),
  foot: false,
  steps: (
    ("P2", "I2", "appointments for this patient"),
    ("I2", "X2", "ask about referrals"),
    ("I2", "S2", "ask about slots"),
    ("X2", "I2", "referrals"),
    ("S2", "I2", "slots"),
    ("I2", "P2", "merged answer, kept nowhere"),
  ),
)

#set page(width: 16.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
