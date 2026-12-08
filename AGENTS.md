# Notes for editing this repository

A research note on patient records in the NHS, written in Typst. The
subject is factual and cited; the prose is plain. Read this before
changing `main.typ`, `refs.yml`, `data/*.csv` or `theme.typ`.

## What the document is

A description of how records are held and moved, with sources. Not
advocacy, not a proposal. The reader is technical and will check claims,
so every factual statement carries `#cite(<key>)` or says it is an
estimate. Where the evidence is thin, say so in the sentence ("The
figures have limits").

## Voice

- Short declaratives. Subject, verb, object. One claim per sentence. A
  section can be one paragraph; a paragraph can be one sentence.
- Concrete nouns and numbers, not adjectives: "about 3,700 practices",
  not "a large number of practices". No triads of adjectives ("faster,
  safer and more joined up").
- Attribute contested figures to whoever published them: "DHCW reports
  more than three-quarters of a million registered users".
- British spelling: organisation, programme, licence (noun), centre.
- Sentence-initial "But" and "And" are fine.

## Rules

New prose fails if it trips any of these.

1. **Meta-talk.** No throat-clearing openers ("Here is...", "In today's
   landscape...", "This document answers the following questions, in
   order"), no rhetorical-question transitions (the document asks
   questions only in About, as a contents list), no "Honestly," or "To be
   clear,", and no "In summary," "Ultimately," or "Moving forward,"
   endings. Start with the claim; stop at the last point. The one
   exception is the About list on the title page, which is a contents
   list and needs a lead-in: "This document addresses the following
   questions:" is allowed there and nowhere else.
2. **Negative definition.** State what something is; never reach it by
   rejecting a strawman ("It's not about X; it's about Y", "not just A
   but B"). Headings too: "The App is a window, not a copy" → "Portals".
3. **Metronome.** Vary sentence length. After a long, multi-clause
   sentence, use a blunt 4–6 word one. Never stack three parallel
   fragments.
4. **Significance claims.** No "crucial", "vital", "key", "a testament
   to", "It is worth noting", "Importantly", "Notably", and no trailing
   "-ing" clause that asserts significance ("...underscoring the
   importance of", "...paving the way for..."). State the mechanism.
5. **Subject first.** A clause is not a subject; a heading has a head
   noun. "What crosses is limited to…" → "This is limited to…"; "Where
   each screen comes from" → "Sources for each screen". Fronted when/
   because clauses are fine if the main clause names its subject.
   Question-marked headings and the About list are exempt.
6. **Count wording.** Report what a count includes, not what kind of
   number it is. Never "a floor", "a minimum", "conservative", "an
   underestimate" or "approximate". Name the exclusion: "Systems without
   a Spine connection are not counted", not "the figure is a floor".
7. **Punctuation.** Periods, commas, parentheses. No em dash as a
   dramatic pause, no mid-sentence colon for a reveal. The one allowed em
   dash is the appositive aside, one or two a page (see Formatting).
8. **Unsupported claims.** No "may potentially", "can often"; say when,
   how many, or under which condition, or say unknown. Claim no more than
   the evidence supports: controller status is decided case by case, so
   do not state it flat.
9. **Headings.** Name the thing, not an opinion or the author's
   arrangement: "Portals", "The major systems", "Relevant
   specifications", "Summary". No counts that go stale ("Nine systems
   carry most of the movement").
10. **Concrete actor.** Describe the mechanism and name the organisation
    or the rule. No metaphor (postbox, switchboard, filing cabinet), no
    "the system wants", "the platform decides". A document does not
    say, promise or decide either; the organisation that published it
    states, reports or lists. Write "NHS England states", not "the
    page says".
11. **Section scope.** A section describes its own subject, not another
    section's table and not the argument its descriptions make. Point at
    another section with a label; do not recite it.
12. **Dictionary definition.** No sentence explains a word the reader
    already has: what a standard is, what an index holds, what a portal
    does. Start with the claim about the specific system, and cut the
    opener that defines the category.

The test: read the sentence aloud. If it sounds like a brochure, a
consultancy deck or a press release, rewrite it as a statement of fact
with an actor and a number.

## Banned words

Delete and replace with the concrete noun or number: ecosystem, journey,
delve, unpack, harness, leverage, robust, at scale. For "default-on" and
"opt-out", write the behaviour: "Practices must open it to patients
without being asked".

## Formatting conventions

These look like errors; they are not.

- `---` renders an em dash, used only for the appositive aside ("the SCR
  --- 96% of people, GP-sourced --- and shared care records"). Straight
  quotes in source; Typst converts them. Quotations keep the punctuation
  of their source.
- Bold run-in labels: `#strong[Legal right.]` for definition fields.
- Table captions are noun phrases, no colon: "Location and retention of
  GP records."
- About is passed to the template as `about:` and set on the title page.
  Its label is 14pt bold sans, centred, and is a block rather than a
  heading, so it never reaches the contents. The parameter name and the
  label text are the same word; rename both or neither. About may refer
  to the document itself: it is the only section exempt from the
  meta-talk ban in Rule 1.
- Numbers under ten are spelled out as counts in prose; figures for
  measurements, money and years.
- System descriptions use a five-field pattern (*Stores*, *Accepts*,
  *Serves*, *Direction*, *Copy*). Keep the order and the wording.

## Initialisms

- Expand at first use, in running text or in the table cell where the
  term first appears. Never let the acronym arrive in a table and the
  expansion arrive two pages later.
- Left alone: API, CSV, PDF, URL, ID, IT, REST, UK, NHS, GP, A&E.
- Not initialisms: EMIS Web, SystmOne, TPP, GP2GP, INPS, MEDITECH, HIVE,
  INTEROPen, 6B. Specification names as published: HL7, ITK3, BaRS, dm+d.

## Repository mechanics

- Build: `make`. Output is `nhs_YYYY-MM-DD.pdf`, stamped by the `date`
  input. PDFs are gitignored; do not commit them.
- Tables: CSV in `data/`, first row the header, rendered with
  `#datatable(path, widths, caption: [...])`. Widths are percentages
  summing to 100. First column bold unless `bold-first: false`.
- Glossary: `data/glossary.csv` is the single source for identity facts
  (term, expansion, type, what, pedigree, scope, nations, status, cite).
  The body keeps its own wording and its own five-field descriptions; the
  glossary holds identity only, so neither restates the other. Tables that
  need an expansion look it up with `#glexp("KEY")` rather than copying it
  (`data/categories.csv` holds bare terms for this reason). `make check`
  fails if a term is missing or an expansion in the text disagrees. The
  glossary prints the type as a two-letter code (Or, Pr, Se, Sy, In, St,
  Te, La) with a legend above the table, and each type section opens with one
  sentence saying what that type of thing is; the CSV holds the full word.
- Figures: `figs/fig-*.typ`, each exporting `fig`, imported by `main.typ`
  and wrapped in `#figure` with a noun-phrase caption. The lane diagram uses
  `figs/lib.typ`, where a dot marks the end that asks first, an arrowhead in
  the middle marks the direction the data travels, and a dotted line means a
  link is opened and nothing passes through. The plumbing graph colours each
  node by class (store, copy, index, transfer, portal, transaction) and keys the
  classes under the drawing. Charts read their numbers from
  the CSV the table already uses. `make figs` builds each figure alone.
  Packages are pinned (`@preview/cetz`, `diagraph`, `merman`, `primaviz`), so
  the first build on a clean machine needs network once.
- References: add to `refs.yml` with `type`, `author`, `title`, `url`,
  and `date` where known. Cite as `#cite(<key>)`; several keys allowed.
  IEEE style, numbered by first citation, so keys can go anywhere in the
  file.
- Cross-references: put `<sec-name>` on a heading and use `@sec-name`.
  Prefer the label over a typed section number.
- No manual page breaks, `#block(breakable: false)` wrappers or spacing
  hacks. Typst handles pagination. Check content with `typst compile` and
  `pdftotext`; do not inspect rendered pages for layout.
- One claim, one citation. Split a sentence that combines two sources, or
  cite both.

## Before finishing

Run `make check` and `typst compile main.typ`; both must exit clean. Figures
are the one exception to checking with `pdftotext`: render the pages and look
at them, because a diagram's faults do not appear in the text. Then re-read Rules and
Banned words once against the new prose.
