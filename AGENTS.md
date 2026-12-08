# Notes for editing this repository

A research note on patient records in the NHS, written in Typst. The
subject is factual and cited; the prose is plain.

Read this before changing `main.typ`, `refs.yml` or `data/*.csv`.

## What the document is

- A description of how records are held and moved, with sources. Not
  advocacy, not a proposal.
- The reader is technical and will check claims. Every factual statement
  carries `#cite(<key>)`.
- Where the evidence is thin, say so in the sentence. Examples in the
  text: "The figures have limits", "Most of this note is descriptive,
  but three of its subjects are actively contested".

## Voice

- Short declaratives. Subject, verb, object. One claim per sentence.
- Concrete nouns and numbers instead of adjectives. "About 3,700
  practices", not "a large number of practices".
- Attribute contested figures to whoever published them: "DHCW reports
  more than three-quarters of a million registered users".
- British spelling: organisation, programme, licence (noun), centre.
- Sentence-initial "But" and "And" are fine. The document uses them.
- A section can be one paragraph. A paragraph can be one sentence.

## Prose & Style Constraints

Rules for new prose. The table after them gives the failures actually
seen in this repository.

1. **Zero throat-clearing:** Start sentence 1 with the core answer or
   claim. Cut meta-openers ("Here is...", "It is important to note...",
   "In today's landscape...").
2. **Ban negative parallelism:** Never define something by rejecting a
   strawman first ("It's not about X; it's about Y" or "This isn't just
   A—it's B"). State what it is directly.
3. **Break the metronome:** Vary sentence length deliberately. Follow a
   long, multi-clause explanation with a blunt 4–6 word sentence. Never
   stack three parallel fragments in a row.
4. **Cut participial tack-ons:** Do not end declarative sentences with
   trailing "-ing" clauses that assert significance (e.g., "...
   underscoring the importance of...", "...paving the way for...").
5. **Show mechanism, ban significance claims:** Never assert that
   something is "crucial," "vital," "key," or "a testament to." State the
   concrete causal effect instead.
6. **No rhetorical scaffolding:** Do not use rhetorical questions to
   transition between paragraphs, and do not announce your own candor
   ("Honestly,", "To be clear,").
7. **Punctuation discipline:** Avoid em-dashes for dramatic pauses and
   mid-sentence colons used for theatrical reveals. Use periods, commas,
   or parentheses.
8. **Zero-fluff endings:** Stop when the final point is made. Never add a
   concluding summary paragraph starting with "In summary,", "Ultimately,"
   or "Moving forward."
9. **Report what a count includes, not what kind of number it is:** Never
   call a figure "a floor", "a minimum", "conservative", "an
   underestimate" or "approximate" as a way of qualifying it. State what
   is counted and what is excluded: "Systems without a Spine connection
   are not counted in these figures", not "The figure is a floor rather
   than a total, because ... are not counted". The characterisation is
   something the reader has to decode; the exclusion is the content.

10. **Name the subject first.** A clause is not the subject of a sentence
   or the head of a heading. "What crosses is limited to …" → "This is
   limited to …"; "What varies is who must implement them" →
   "Implementation is mandatory for some and optional for others"; "Where
   each screen comes from" → "Sources for each screen". A fronted "when" or
   "because" clause is fine when the main clause names its subject.
   Question-marked headings and the About list are exempt.

11. **Keep to the subject.** A section describes its own subject: not
   another section's table ("eight of the nine rows leave no copy in the
   App"), and not the argument its own descriptions already make ("A view
   confers no holding. A copy does confer a holding."). Point at another
   section with a label; do not recite it.

Local calibration: the note uses `---` for appositive asides ("...the
SCR --- 96% of people, GP-sourced --- and shared care records..."). That
is not a dramatic pause, but keep it to one or two a page. Quotations
keep the punctuation of their source.

## Tells to avoid

This is the list of habits to watch for, with the replacement. Examples
marked *history* come from the commit log; the rest are from review
comments on this note.

| Tells | What is wrong with it | Write instead |
|---|---|---|
| **The reversal in a heading.** "The App is a window, not a copy" | Wit, not a category. The reader has to decode it before they know what the section is | "Portals": name the thing. The same contrast inside a sentence is fine when it carries information ("the viewer rather than the store") |
| **The upgrade.** "not only an architectural choice; it is a licence condition" | Same reversal with extra ceremony | "The restriction is contractual as well as architectural" |
| **The opinion in a heading.** "The systems that matter" | The document does not have opinions about importance; it has a scope | "The major systems", or name the set: "Stores, copies, indexes, pipes and portals" |
| **The inflated title.** "The specifications these are built to" | Grand; describes the author's arrangement of the material, not the material | "Relevant specifications" |
| **The maintenance count.** "Nine systems carry most of the movement" | Becomes false the moment a system is added or merged | "System responsibilities: a store holds the record, a copy holds some of it nationally, …" |
| **The characterisation of a number.** "The figure is a floor rather than a total, because … are not counted" | Qualifies the figure instead of stating its scope; the reader has to work out what is in it | "… are not counted in these figures": name the excluded set, and let the number stand |
| **The placeholder opener.** "Where the record sits, and for how long"; "What crosses is limited to …"; "Where each screen comes from" | The subject arrives after the verb, or never; the reader holds a blank until the noun turns up | "Location and retention of GP records"; "This is limited to …"; "Sources for each screen" |
| **The borrowed detail.** "Section 1.6 sets out … eight of the nine rows leave no copy"; **the restated thesis.** "A view confers no holding. A copy does confer a holding." | The first asks the reader to hold another section's table in mind, and they will not turn back; the second re-argues what the descriptions have just shown | Keep the detail in the section that owns it; stop when the description ends |
| **The meta-sentence.** "This document answers the following questions, in order" *(history)* | Announces structure the headings already show | "This document addresses the following questions", once, in About, where it is a list of contents by other means |
| **The flourish in a title.** "What this adds up to" *(history)* | Summary dressed as a conclusion | "Summary" |
| **The flat legal claim.** "cannot lawfully answer as controller" *(history)* | Stronger than the evidence supports | "In the typical processor arrangement the supplier owes the patient no freestanding duty … though controller status is decided case by case" |
| **The unhelpful hedge.** "may potentially", "can often" | Not falsifiable, so not checkable | Say when, how many, or under which condition. If unknown, say unknown |
| **The triad.** "faster, safer and more joined up" | Three adjectives where one measurement belongs | One number, or nothing |
| **"It is worth noting", "Importantly", "Crucially", "Notably"** | Tells the reader what to feel | Delete. If the sentence matters, it matters without the flag |
| **"ecosystem", "journey", "delve", "unpack", "harness", "leverage", "robust", "at scale"** | Imported vocabulary; each one displaces a concrete word | Name the systems, the number, the mechanism |
| **"default-on", "opt-out"** | A compound coined for a slide; it names the setting, not the behaviour | "Practices must open it to patients without being asked" |
| **"not just X but Y"** | Same as the reversal, in list form | State Y |
| **Rhetorical questions** | The document asks questions only in About, where they are a contents list and are answered in order | State the answer |
| **The summary of the summary.** "In conclusion, X, Y and Z" | Repeats the section the reader just read | Delete, or leave one sentence that adds a fact |
| **Metaphor in the text.** postbox, switchboard, whiteboard, filing cabinet | Useful in conversation; in the note it substitutes for the mechanism | Describe the mechanism, then the reader can invent the metaphor |
| **Personification with a verb of intent.** "the system wants", "the platform decides" | Hides who decided | Name the organisation or the rule |
| **Em dashes in every paragraph** | The note uses em dashes (`---`) for asides; three in a paragraph is a tic | Full stop, or a colon |

The test: read the sentence aloud. If it sounds like a brochure, a
consultancy deck or a press release, rewrite it as a statement of fact
with an actor and a number.

## Things that look odd but are deliberate

- `---` renders an em dash. Straight quotes in the source; Typst
  converts them.
- Bold run-in labels: `#strong[Legal right.]` for the fields of a
  definition paragraph.
- Table captions are noun phrases, no colon: "Location and retention of
  GP records."
- About is passed to the report template as `about:` and set on the title
  page, which then breaks to the contents. Its heading is `outlined:
  false`, so it is not listed in the contents. The parameter name and the
  heading text are the same word; rename both or neither.
- Numbers under ten spelled out when they are counts of things in prose;
  figures for measurements, money and years.
- A five-field pattern for system descriptions (*Stores*, *Accepts*,
  *Serves*, *Direction*, *Copy*). Keep the order and the wording.

## Initialisms

- Expand at first use, either in running text or in the table cell where
  the term first appears. "Message Exchange for Social Care and Health
  (MESH) is the fourth kind of service on the Spine"; "NHS England; the
  NHS Business Services Authority (NHSBSA) for payment".
- If a term first appears in a table, expand it in that cell. Do not let
  the acronym arrive in a table and the definition arrive two pages later.
- In general use, left alone: API, CSV, PDF, URL, ID, IT, REST, UK, NHS,
  GP, A&E.
- Names are not initialisms: EMIS Web, SystmOne, TPP, GP2GP, INPS,
  MEDITECH, HIVE, INTEROPen, 6B. Specification names are used as
  published: HL7, ITK3, BaRS, dm+d.

## Repository mechanics

- Build: `make`. The output is `nhs_YYYY-MM-DD.pdf`, stamped by the
  `date` input. PDFs are gitignored; do not commit them.
- Tables: CSV in `data/`, first row is the header, rendered with
  `#datatable(path, widths, caption: [...])`. Widths are percentages and
  should sum to 100. The first column is bold unless `bold-first: false`.
- References: add to `refs.yml` with `type`, `author`, `title`, `url`,
  and `date` where known. Cite as `#cite(<key>)`; several keys are
  allowed. IEEE style, numbered by first citation, so keys can be added
  anywhere in the file.
- Cross-references: put `<sec-name>` on a heading and use `@sec-name`.
  Prefer the label over a typed section number.
- Do not add manual page breaks, `#block(breakable: false)` wrappers or
  spacing hacks to fix pagination. Typst handles it; the text is still
  moving. Build with `typst compile` to catch errors and unresolved
  labels. Read the text with `pdftotext` when checking content. Do not
  inspect rendered pages for layout.
- One claim, one citation. If a sentence combines two sources, split it
  or cite both.

## Before finishing a change

- Every new factual statement has a citation, or says it is an estimate.
- No initialism appears before its expansion.
- No sentence makes a clause its subject, and no heading lacks a head noun.
- No heading states an opinion.
- No adjective that is not measured.
- No sentence that exists only to introduce the next sentence.
- Counts are absent or derived from a cited table.
- No figure is called a floor, a minimum or an estimate; its exclusions are named.
- `typst compile main.typ` exits clean.
