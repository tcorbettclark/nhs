# Notes for editing this repository

A research note on patient records in the NHS, written in Typst. The subject is
factual and cited. Read this before changing `main.typ`, `refs.yml`,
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

## Formatting conventions

These look like errors; they are not.

- `---` renders an em dash and `-` is a hyphen. `VOICE.md` says where a dash
  may go. Straight quotes in source; Typst converts them.
- Bold run-in labels: `#strong[Legal right.]` for a definition field.
- About is passed to the template as `about:` and set on the title page. Its
  label is 14pt bold sans, centred, and is a block rather than a heading, so it
  never reaches the contents. The parameter name and the label text are the
  same word; rename both or neither. About may refer to the document itself: it
  is a contents list, which is why it carries the lead-in that Rule 12 of
  `VOICE.md` allows and nothing else does.
- Table captions are passed to `#datatable` as a noun phrase; `VOICE.md` gives
  the form.
- System descriptions use a five-field pattern (*Stores*, *Accepts*, *Serves*,
  *Direction*, *Copy*). Keep the order and the wording.

## Initialisms

- The mechanics for acronyms: expand at first use, in running text or in the
  table cell where the term first appears. Never let the acronym arrive in a
  table and the expansion arrive two pages later.
- Left alone: API, CSV, PDF, URL, ID, IT, REST, UK, NHS, GP, A&E.
- Not initialisms: EMIS Web, SystmOne, TPP, GP2GP, INPS, MEDITECH, HIVE,
  INTEROPen, 6B. Specification names as published: HL7, ITK3, BaRS, dm+d.

## Repository mechanics

- Build: `make`. Output is `nhs_YYYY-MM-DD.pdf`, stamped by the `date` input.
  PDFs are gitignored; do not commit them.
- Tables: CSV in `data/`, first row the header, rendered with
  `#datatable(path, widths, caption: [...])`. Widths are percentages summing to
  100. First column bold unless `bold-first: false`.
- Glossary: `data/glossary.csv` is the single source for identity facts (term,
  expansion, type, what, pedigree, scope, nations, status, cite). The body keeps
  its own wording and its own five-field descriptions; the glossary holds
  identity only, so neither restates the other. Tables that need an expansion
  look it up with `#glexp("KEY")` rather than copying it (`data/categories.csv`
  holds bare terms for this reason). `make check` fails if a term is missing or
  an expansion in the text disagrees. The glossary prints the type as a
  two-letter code (Or, Pr, Se, Sy, In, St, Te, La) with a legend above the
  table, and each type section opens with one sentence saying what that type of
  thing is; the CSV holds the full word.
- Figures: `figs/fig-*.typ`, each exporting `fig`, imported by `main.typ` and
  wrapped in `#figure` with a noun-phrase caption. The lane diagram uses
  `figs/lib.typ`, where a dot marks the end that asks first, an arrowhead in the
  middle marks the direction the data travels, and a dotted line means a link is
  opened and nothing passes through. The plumbing graph colours each node by
  class (store, copy, index, transfer, portal, transaction) and keys the classes
  under the drawing. Charts read their numbers from the CSV the table already
  uses. `make figs` builds each figure alone. Packages are pinned
  (`@preview/cetz`, `diagraph`, `merman`, `primaviz`), so the first build on a
  clean machine needs network once.
- Cross-references: put `<sec-name>` on a heading and use `@sec-name`. Prefer
  the label over a typed section number.
- No manual page breaks, `#block(breakable: false)` wrappers or spacing hacks.
  Typst handles pagination. Check content with `typst compile` and `pdftotext`;
  do not inspect rendered pages for layout.

## Before finishing

Run `make check` and `typst compile main.typ`; both must exit clean. Figures are
the one exception to checking with `pdftotext`: render the pages and look at
them, because a diagram's faults do not appear in the text. Then re-read
`VOICE.md` once against the new prose.
