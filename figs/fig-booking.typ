// Figure: an appointment lookup through the Patient Care Aggregator.
#import "@preview/merman:0.7.0": mermaid
#let fig = mermaid(
  "sequenceDiagram
    participant App as NHS App
    participant PCA as PCA
    participant ERS as e-RS
    participant BK as booking system
    App->>PCA: appointments for this patient
    PCA->>ERS: ask about referrals
    PCA->>BK: ask about slots
    ERS-->>PCA: referrals and slots
    BK-->>PCA: slots
    PCA-->>App: merged answer, kept nowhere",
  theme: "neutral",
  site-config: (themeVariables: (fontFamily: "Libertinus Serif")),
)

#set page(width: 14cm, height: auto, margin: 0.4cm)
#set text(font: "Libertinus Serif", size: 8pt)
#fig
