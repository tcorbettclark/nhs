// Figure: a repeat prescription from request to collection.
// A solid arrow is a message or a response; dotted is reserved for a link that moves the user and no data.
#import "@preview/merman:0.7.0": mermaid
#let fig = mermaid(
  "sequenceDiagram
    participant App as NHS App
    participant IM1 as IM1
    participant GP as GP system
    participant EPS as EPS
    participant Ph as Pharmacy
    participant BS as NHSBSA
    App->>IM1: repeat request
    IM1->>GP: write the request
    GP->>EPS: prescription
    EPS->>Ph: prescription
    EPS->>App: prescription status
    App->>Ph: barcode at collection
    Ph->>EPS: dispensed
    EPS->>BS: dispense record for payment",
  theme: "neutral",
  site-config: (themeVariables: (fontFamily: "Libertinus Serif")),
)

#set page(width: 14cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
