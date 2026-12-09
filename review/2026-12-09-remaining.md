# Remaining items

Date: 2026-12-09. State: every item from the December 2026 review is applied except those listed below. `make check` and the build pass. Changes are in the working tree, uncommitted.

## 1. Awaiting your decision

**The plumbing figure (`figs/fig-plumbing.typ`).** Three questions:

- EPS is drawn as a *copy* (light blue) while the text in @sec-plumbing places it with the transfer mechanisms, as a system that leaves a dispense record behind. Choose: keep EPS in the transfer class, keep it as a copy, or give it a class of its own.
- Three nodes are drawn but not described in the section: Trust EPR (`trust`), Pharmacy system (`pharm`) and 111 and out of hours (`ooh`). Choose: add one sentence each, or remove the nodes and the edges that reach them (`trust -> mesh`, `trust -> nrl`, `eps -> pharm`, `scr -> ooh`).
- The figure key says "index" with a dotted border, which matches @sec-plumbing; no change is proposed unless the classes above change.

## 2. Needs a source; no fix possible yet

**`data/epr.csv` type bands.** The Epic, Expanse, bespoke in-house and long-tail rows list fewer trust types than 6B records. From the 6B table: Epic also covers mental health/community and integrated care; Expanse also covers a women's hospital and specialist; the bespoke builds include three acute trusts; the long tail includes ambulance and integrated care and no specialist trust. Nothing published gives the type of each trust, so the bands can only be widened or removed, not verified.

**`data/epr.csv` notes with no source.** The Nervecentre note ("started as an ED system and ePMA, expanded to EPR") and the Epic entry dates (Cambridge 2014, GOSH 2017) were not reached by any reviewer, and the Epic dates are cited only on the rows of `epr.csv` caption keys that do not mention them. Either find a source or cut the notes.

**Wales, EPS GP target.** The text records the November 2026 target and that DHCW has published no confirmation it was met. If DHCW confirms it, one sentence changes.

## 3. Not reviewed at all

Four areas were never audited against their sources, because the review stopped before those lanes reported:

- the counts section (`= Counts of systems, products and instances`, about lines 460 to 570);
- the stores and indexes section (about lines 590 to 700);
- the 86 glossary rows in `data/glossary.csv` against the sources named in their `cite` column;
- a whole-document numerical consistency pass across prose, CSV tables and figures.

Each is one bounded run with the `source-auditor` agent at `.pi/agents/source-auditor.md`. Nothing in those areas was changed in this round except where a figure or a sentence overlapped another section's fix.

## 4. Housekeeping

- `.pi/agents/source-auditor.md` and `review/` (two files) are untracked. Delete the agent file when the review is finished; keep or delete the reports as you prefer.
- `refs.yml` now holds several keys that are no longer cited (the legislation mirror, the law firm blog, two ICO pages, the stale gov.uk page, the second-reading page). Typst prints only cited entries, so they are harmless; they can be deleted in a cleanup.
- The PDF `nhs_2026-12-09.pdf` is gitignored and up to date.
