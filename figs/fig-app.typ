// Figure: the four routes by which data reaches the NHS App.
// Convention: a dot marks the end that asks first, an arrowhead in the middle
// marks the direction the data travels, and a dotted line means a link is
// opened and nothing passes through the App.
#import "lib.typ": arch
#let fig = arch(
  left: (title: [NHS App], note: [shows data held by other systems]),
  lanes: (
    (gate: [NHS API platform], note: [national API, FHIR], source: [PDS, EPS]),
    (gate: [IM1 or GP Connect], note: [supplier interface], source: [GP system], write: true),
    (gate: [Patient Care Aggregator], note: [aggregator], source: [e-RS, booking system], write: true),
    (gate: [Trust portal], note: [embedded or link out: letters, questionnaires], link: true, span: true),
    (gate: [Messaging service], note: [push, stored in the App], source: [sending organisation], push: true),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 14.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
