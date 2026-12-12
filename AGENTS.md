# Notes for editing this repository

A research note on patient records in the NHS, written in Typst. The subject is
factual and cited. Read this before changing `nhs-patient-records.typ`, `refs.yml`,
`data/*.csv` or `theme.typ`.

The prose rules — sentences, paragraphs, sections, headings, words,
punctuation — are in `VOICE.md`. This file covers the document, the citations
and the mechanics.

## What the document is

A description of how records are held and moved, with sources. Not advocacy,
not a proposal. The reader is technical and will check claims, so every factual
statement carries `#cite(<key>)` or says it is an estimate.

## Citations

- One claim, one citation. Split a sentence that combines two sources, or cite
  both.
- Add to `refs.yml` with `type`, `author`, `title`, `url`, and `date` where
  known. Cite as `#cite(<key>)`; several keys allowed.
- IEEE style, numbered by first citation, so keys can go anywhere in the file.
- One exception: a step in `Routine activities` marked `inferred` carries no
  citation, because no single source states it. The sentence under that table
  names the systems and the claims the step follows from, each cited. An
  `inferred` step without that sentence is a defect, and `inferred` is not a
  way to skip a source that exists.

## Formatting conventions

These look like errors; they are not.

- `---` renders an em dash and `-` is a hyphen. `VOICE.md` says where a dash
  may go. Straight quotes in source; Typst converts them.
- Bold run-in labels: `#strong[Legal right.]` for a definition field.
- About is passed to the template as `about:` and set on the title page. Its
  label is 14pt bold sans, centred, and is a block rather than a heading, so it
  never reaches the contents. The parameter name and the label text are the
  same word; rename both or neither. About may refer to the document itself: it
  is a list, and it carries the lead-in that rule 30 of `VOICE.md` requires.
- Table captions are passed to `#datatable` as a noun phrase; `VOICE.md` gives
  the form.
- System descriptions use a five-field pattern (*Stores*, *Accepts*, *Serves*,
  *Direction*, *Copy*). Keep the order and the wording. The five fields state
  the rule for one system; a row of a `Routine activities` table states one
  instance of it. Each field is its own line, and a description states every
  field in full rather than pointing at another system's ("Accepts as EMIS
  Web"). Where the two disagree, the row or the field is wrong, and the
  activities stream reports which.
- `= Routine activities` has one `==` per activity, in the order a patient or a
  clinician meets them, and each activity ends by saying where the record
  rests. Each activity draws a ladder and prints a table from the same rows, so
  the picture and the detail cannot disagree: `let rows = (…)` then
  `activity-ladder(rows)` then `activity-table(rows)`.
- A row is `(step, from, to, short, what, standard, source)`. `from` and `to`
  hold a node id as a string, which the table draws with the class mark and the
  ladder heads with, or plain words for a person, a practice or the NHSBSA,
  because those are not nodes. `short` is the two or three words the ladder
  draws and must fit between two columns; `what` is the full phrase for the
  table. A row with no source is `[#emph[inferred]]` and needs the sentence
  under the table saying what it rests on.
- Node ids, names and classes live in `data/nodes.csv`. The map in
  `figs/fig-plumbing.typ` draws those nodes, and the tables name them. Each
  node carries the mark of its class, drawn once in `figs/palette.typ` as
  `class-swatch`: the map fills a box with it, a table puts the same box beside
  the id, and the key under the map repeats it. Shape carries the class as much
  as colour does, so the tables do not depend on a reader telling blue from
  grey. `make check` fails if a table names a node the map does not draw, or a
  node appears in no activity.

## Initialisms

- The mechanics for acronyms: expand at first use, in running text or in the
  table cell where the term first appears. Never let the acronym arrive in a
  table and the expansion arrive two pages later.
- Left alone: API, CSV, PDF, URL, ID, IT, REST, UK, NHS, GP, A&E, LLM.
- Not initialisms: EMIS Web, SystmOne, TPP, GP2GP, INPS, MEDITECH, HIVE,
  INTEROPen, 6B. Specification names as published: HL7, ITK3, BaRS, dm+d.

## Repository mechanics

- Build: `make` writes three files to `out/`: `nhs-patient-records_YYYY-MM-DD.pdf`,
  `nhs.md` and `nhs-app-extension_YYYY-MM-DD.pdf`, the PDFs stamped by the `date`
  input. PDFs are gitignored; the Markdown edition is committed. `make md` and
  `make app-extension` build one of them.
- Machine-readable edition: the Markdown file is the note's HTML export
  (`--input target=html`) converted by `tools/markdown.py`. It is committed
  under one stable name, `out/nhs.md`, because a retrieval pipeline should not
  need Typst and a link to it should not go stale; the cover links it. In HTML mode the template
  exports the body only, and a figure that draws in the PDF must render its
  data as a table, or the Markdown loses it: `fig-counts`, `fig-epr-kinds` and
  `fig-plumbing` each do this. The same run writes one file per numbered
  section to `out/sections/`, with an index, for a fetch that caps before the
  whole note arrives; those files are committed too. `llms.txt` at the
  repository root indexes the edition and the sections, following the llms.txt
  convention; its section list is generated between markers by
  `tools/markdown.py`, so do not edit that block by hand.
- Tables: CSV in `data/`, first row the header, rendered with
  `#datatable(path, widths, caption: [...])`. Widths are percentages summing to
  100. First column bold unless `bold-first: false`.
- Figures: the map is a plate. It sits on a landscape page of its own
  (`#page(flipped: true)[...]`), because every activity in `Routine
  activities` refers back to it and a route cannot be traced on a drawing
  set to text width. The section heading goes inside that page, or the page
  before ends with a heading and nothing under it. `tools/review_coverage.py`
  therefore reads an indented top-level heading as a section. Do not move it
  back into a column of text. The App routes are
  `figs/fig-app.typ`; both read their node ids from `data/nodes.csv`. An
  activity's sequence belongs in its table, and the ladder is drawn from the
  same rows, one arrow per step, each arrow labelled with the step number the
  table gives it. No activity carries a second drawing.
- Glossary: `data/glossary.csv` is the single source for identity facts (term,
  expansion, type, what, pedigree, scope, nations, status, cite). The body keeps
  its own wording and its own five-field descriptions; the glossary holds
  identity only, so neither restates the other. Tables that need an expansion
  look it up with `#glexp("KEY")` rather than copying it (`data/categories.csv`
  holds bare terms for this reason). `make check` fails if a term is missing or
  an expansion in the text disagrees. The glossary prints the type as a
  two-letter code (Or, Pr, Se, Sy, In, St, Te, La) with a legend above the
  table, and each type section opens with one sentence saying what that type of
  thing is; the CSV holds the full word. `nhs-app-extension.typ` prints the terms
  its own text uses, held in its `#let app-terms` tuple and filtered from the
  same rows, with no type column and no grouping by type; `make check` fails
  when that tuple and the file disagree, because Typst cannot read the prose it
  is setting.
- Figures: `figs/fig-*.typ`, each exporting `fig`, imported by `nhs-patient-records.typ` and
  wrapped in `#figure` with a noun-phrase caption. The lane diagram uses
  `figs/lib.typ`, where a dot marks the end that asks first, an arrowhead in the
  middle marks the direction the data travels, and a dotted line means a link is
  opened and nothing passes through. The plumbing graph colours each node by
  class (store, copy, index, transfer, portal, transaction) and keys the classes
  under the drawing. Charts read their numbers from a CSV in `data/`, the same
  one a table uses where the section has a table. `make figs` builds each figure alone. Packages are pinned
  (`@preview/cetz`, `diagraph`, `primaviz`), so the first build on a
  clean machine needs network once.
- Cross-references: put `<sec-name>` on a heading and use `@sec-name`. Prefer
  the label over a typed section number.
- No manual page breaks, `#block(breakable: false)` wrappers or spacing hacks.
  Typst handles pagination. Check content with `typst compile` and `pdftotext`;
  do not inspect rendered pages for layout.

## Before finishing

Run `make check` and `typst compile nhs-patient-records.typ`; both must exit clean. Figures are
the one exception to checking with `pdftotext`: render the pages and look at
them, because a diagram's faults do not appear in the text. Then re-read
`VOICE.md` once against the new prose.
