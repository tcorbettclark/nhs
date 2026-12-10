// Figure: the routes by which data reaches the NHS App.
// Convention: a dot marks the end that asks first, an arrowhead in the middle
// marks the direction the data travels, and a dotted line means a link is
// opened and nothing passes through the App.
#import "lib.typ": arch
#let fig = arch(
  left: (title: [NHS App], note: [no record of its own]),
  lanes: (
    (gate: [NHS API platform], note: [national API, FHIR], source: [PDS, EPS, and NHS Blood and Transplant], write: true),
    (gate: [IM1 or GP Connect], note: [supplier interface], source: [GP system], write: true),
    (gate: [Patient Care Aggregator], note: [aggregator], source: [e-RS, booking system], write: true),
    (gate: [Another organisation's site], note: [embedded web application], link: true, span: true),
    (gate: [Trust portal], note: [link out: letters, questionnaires], link: true, span: true),
    (gate: [Messaging service], note: [push, stored in the App], source: [sending organisation], push: true),
  ),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 14.2cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
