// Figure: one exchange with a GP system through IM1.
// A solid arrow is a request, a dotted arrow a response, as Mermaid draws them.
#import "@preview/merman:0.7.0": mermaid
#let fig = mermaid(
  "sequenceDiagram
    participant App as NHS App
    participant IM1 as IM1
    participant GP as GP system
    App->>IM1: ask for the record
    IM1->>GP: read
    GP-->>IM1: record
    IM1-->>App: record
    App->>IM1: repeat request
    IM1->>GP: write",
  theme: "neutral",
  site-config: (themeVariables: (fontFamily: "Libertinus Serif")),
)

// Standalone preview: a module's content is not laid out when imported.
#set page(width: 14cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
