# How to run the thorough review

A repeatable review of a note against its sources, its house rules and itself.

Three layers:

- **The plan**, `.pi/plans/<note>.yml`: which note, which files stale a report, and which stream owns which sections and artefacts. One plan per note. This is the only place a section name or a file name belongs.
- **The agents**, `.pi/agents/review-*.md`: the method for one kind of judgement. They hold no note's name and no section label; the launch task tells each one its note and its sections.
- **The tools**, `tools/review_*.py` and `apply_findings.py`: coverage, freshness and the printed launch calls, all read from the plan.

Nothing here is specific to one note, so the file does not date. Record each run's findings in `review/<note>/YYYY-MM-DD-report.md` and its open items in the matching `-remaining.md`.

## 1. Model policy

Two models, both from the `ollama-cloud` provider. The model is pinned in each agent file; a launch can override it with `model:` but should not need to.

| Model | Use | Streams |
| --- | --- | --- |
| `ollama-cloud/glm-5.4` | Deep analysis across the whole document at once, and the grading that overrules a stream. Expensive, so used sparingly. | `consistency`, `adjudicator` |
| `ollama-cloud/deepseek-v4.1-flash` | Quality work that is bounded: fetch, find the passage, quote, judge, apply a checklist, inspect one drawing at a time. Cheap. | every other stream |

Thinking level follows what a stream has to infer, not how long its scope is. `high` where the work requires multi-step reasoning across documents or a high volume of judgement; `medium` where each judgement is small and the volume is the only cost.

| Level | Streams | Why |
| --- | --- | --- |
| `high` | `rights`, `systems`, `plumbing`, `activities`, `prose`, `figures`, `scope`, `approaches`, `consistency`, `adjudicator` | Chains of law, arithmetic, retention and transience; twelve rules applied to every sentence; a drawing judged against a convention; and the two that hold the whole document, or the whole set of reports, at once. At `medium` these streams re-read and stop early. Do not raise `consistency` or `adjudicator` to `xhigh` or `max` without a reason: the cost rises faster than the quality, and the stream scope is the better lever. |
| `medium` | `app`, `nations`, `initiatives`, `glossary`, `references`, `app-today`, `summary` | Locate the passage, compare it with one sentence, judge one fact. The volume is large but each judgement is small, and a higher level mostly buys re-reading. |

If the budget is tight, run a subset (`--only`, `--skip`) rather than all streams; lower the `high` streams to `medium`, starting with `prose`, which reads the most; or run the section streams over two or three sections rather than all of them.

Do not drop the adjudicator to save money. It is one run, it is where duplication and wrong verdicts are removed, and without it the reports are raw. Every stream that is not run becomes a line under `## Not reviewed`; a graded report over a subset is worth more than a full set of ungraded reports.

## 2. The plan

`.pi/plans/<note>.yml` is the source of truth for one note:

```yaml
note: nhs-patient-records
title: Research on Patient Records in the NHS
source: nhs-patient-records.typ
files: [refs.yml, theme.typ, AGENTS.md, VOICE.md]   # a change stales every report
globs: [data/*.csv, figs/*.typ]
streams:
  systems:
    owns: [data/platforms.csv, figs/fig-counts.typ]  # checked by review-check
    sections: [sec-systems, sec-epr-table]           # sec- labels, never headings
  prose:
    whole: true                                      # the whole note, not sections
```

A stream addresses its sections by `sec-` label, never by heading, so a heading rename never touches a stream. `make review-check` enforces the rest: every top-level section has a label, every label is claimed, every named label and file exists, no file is owned twice, and every stream has an agent.

Two plans exist, and the whole-document streams serve both:

| Stream | Scope | Model |
| --- | --- | --- |
| `systems` | Systems overview; Secondary care; Other categories; Relevant specifications; Outages and ransomware attacks | flash, high |
| `plumbing` | System breakdown by type; Transfer mechanisms; Portals | flash, high |
| `activities` | Routine activities; Limitations; the map | flash, high |
| `app` | The NHS App and its subsections | flash, medium |
| `rights` | Patients' rights and supplier obligations; Controllers and processors | flash, high |
| `initiatives` | Patient data standards; Current initiatives; Patient-held records; Summary | flash, medium |
| `nations` | The devolved nations; Supplier obligations | flash, medium |
| `glossary` | Glossary; Appendix | flash, medium |
| `prose` | the whole note for style | flash, high |
| `consistency` | the whole note against itself | glm, high |
| `references` | `refs.yml`, its keys and its citation sites | flash, medium |
| `figures` | every figure, rendered and looked at | flash, high |

The App note (`.pi/plans/nhs-app-extension.yml`) reuses the four whole-document streams and adds five:

| Stream | Scope | Model |
| --- | --- | --- |
| `scope` | Scope; the patient record; assumptions; criteria | flash, high |
| `app-today` | The App today; its sources; the gaps; the routes from a trust | flash, medium |
| `approaches` | Possible approaches; A to D; their figures and step tables | flash, high |
| `summary` | Summary; Q&A | flash, medium |
| `glossary` | Glossary | flash, medium |

Ownership is the plan's `owns` list, not a table in this file: the stream that owns a file checks it, and the adjudicator drops a finding another stream owns unless the owner did not raise it.

## 3. Sequence

Two phases. The first costs most and can be spread over several sessions; the second is one run and can be repeated. Neither replaces the other: without the synthesis nothing has been de-duplicated, nothing has been checked against a source a second time, and the gaps are not written down.

### A. Streams

0. **Preconditions.** Working tree understood (`git status`), `make check`, `make review-check NOTE=<note>` and `typst compile <source>` pass, and the PDF builds. If the note does not build, fix that first. `mkdir -p review/<note>/streams` so the audit trail has a home (the printed calls create it if needed).
1. **Baseline.** Run the checks above and compile to `/tmp/base.pdf`; note the page count.
2. **Choose the set.** `python3 tools/review_status.py --note <note>` lists each stream as current, stale, failed or missing, and prints the launch calls. Run them all on a first review, and a subset afterwards.
3. **Wait.** The harness wakes the session as each finishes. Do not poll, do not sleep, do not call a wait tool for native children. Each stream was told to use best endeavours: two attempts per source, then record what was tried, mark the claim unverified and move on.
4. **Record what came back.** `python3 tools/review_status.py --note <note>` again. A stream that failed says so and is not silently rerun; a stream that is current is kept.

### B. Synthesis

5. **Adjudicate.** `python3 tools/review_status.py --note <note> --adjudicate` prints the call over every current report, names the streams left out, picks a report path that cannot overwrite an earlier synthesis of the same day, and says whether the last synthesis is already out of date.
6. **Parent verification, at string level.** For every Critical finding, fetch the cited source and check that the quoted words occur in it, character for character. This is a grep, not a re-reading: the adjudicator has already judged support. Where a host blocks curl, confirm the fact from two independent sources.
7. **Check the two files.** The adjudicator writes the report, the remaining-items file and the patch list under `review/<note>/`. Every Critical from a stream appears somewhere.
8. **Stop and present.** No edit to the note until the author has read the report.
9. **Apply from the patch list.** `make review-apply NOTE=<note>` applies every `mechanical` finding whose anchor is still verbatim and unique, running `make check`, `make review-check NOTE=<note>` and the compile after each; anything whose anchor has moved is reported, never guessed. Apply `judgement` findings one at a time, in the author's words.
10. **Check the application, optionally.** `make review-diff` runs one cheap stream over the diff: does each finding land as intended, and did any fix introduce a fault.
11. **Figures last.** A figure change needs a render and a look, not a text check.
12. **Delete the review.** `make review-clean NOTE=<note>` when everything is applied. The review is scratch; the note is the master.

## 4. Launch recipe

One call per stream, all in one turn:

```text
python3 tools/review_status.py --note <note>
```

Copy the calls it prints. Each carries the agent, the absolute output path under `review/<note>/streams/`, and a task naming the note's source and its sections. Do not rewrite a call, and do not launch a stream whose report is current. Add a focus, if any, as one extra sentence in `task`.

The printed task is short on purpose: scope, method and output format live in the agent file, and the sections live in the plan, so a run is reproducible and two runs are comparable.

## 5. Partial runs

A review is a subset whenever some reports are current and some are not. This is the normal second and later run.

| State | Meaning |
| --- | --- |
| current | written after the last change to anything the plan says it reads |
| stale | the note, the plan or its agent file changed underneath it |
| failed | the report holds the launcher's failure text, not a review |
| missing | never run |

`--only` and `--skip` choose a subset by stream name:

```text
python3 tools/review_status.py --note <note> --skip app,figures
python3 tools/review_status.py --note <note> --only prose,consistency
```

The two layers are separate. A stream is work: it reads the note and its sources and writes one report. The adjudicator is assembly: it reads the reports **named in its task**, never a glob, so a report from an earlier run cannot leak in and a stream you skipped cannot be forgotten.

| Report state | Reaches the adjudicator |
| --- | --- |
| current | always, whether or not it was rerun in this run |
| stale | only with `--with-stale`, marked with the date it was written |
| failed, missing | never; named under `## Not reviewed` |

`--stale <stream>` forces that verdict for a stream whose report looks current but was written under an older instruction. Skipping a stream costs nothing, provided its report is current; every stream not handed over is named in the task.

Synthesis is its own step and can be run as often as the reports change. Rerunning all streams because one report arrived is not normal; never synthesising is.

**Asking for a run.** Two prompt templates:

```text
/review                                every stream that is not current
/review --note nhs-app-extension       the App note's plan
/review --skip nations,figures         leave those two out
/review --only prose,consistency       these two only
/adjudicate                            synthesise every current report
/adjudicate --with-stale               include stale reports, marked with their date
/adjudicate --only prose,consistency   grade only these two reports
```

Plain English works if it names the note or the streams.

## 6. Output conventions

- Stream reports: `review/<note>/streams/<stream>.md`, one per stream, overwritten by the next run, with `<stream>.rev` holding the commit it was written at. Adjudicated report: `review/<note>/<YYYY-MM-DD>-report.md`, and `-2`, `-3` for a second synthesis the same day. Open items: the matching `-remaining` file. Patch list: `review/<note>/findings.yml`.
- `findings.yml` is a list, one entry per finding: `id`, `kind` (mechanical, judgement, source), `priority`, `file`, `anchor`, `replacement`, `verdict`, and `quote` with `url` where the finding rests on a quotation. `tools/apply_findings.py` reads it and refuses an anchor that is not unique.
- `review/` is untracked and gitignored. It is scratch: `make review-clean NOTE=<note>` deletes that note's directory once the findings are applied. The note and the commits are the record.
- An `output:` path on the launch is a top-level field of the call, not a member of `options`, and must be absolute.
- Findings carry a severity: **Critical** (a reader would notice, or the claim is wrong), **Major** (weak, stale or inconsistent), **Minor** (wording). Each is marked **fix**, **consider** or **note**.

## 7. The evidence protocol

Fixed in the agent prompts, repeated here because it is the part that keeps a review honest.

Four verdicts, and no others. **Supported**: the source states it, and the report quotes the words. **Supported with caveat**: the source is weaker than the prose implies, and the report names the caveat. **Not found**: the source was fetched and does not contain it, and the report quotes the nearest text. **Contradicted**: the source says something else, and the report quotes it. Never a verdict from memory, and never a URL as evidence.

Quotations are checked character by character, including the source's own punctuation. Numbers, dates and the publishing organisation are checked against what the prose says. Where a count is derived, the arithmetic is shown. Where two publications of different dates differ slightly, the difference is noted once as time-sensitive and not chased.

## 8. Pitfalls recorded in earlier runs

- **A child session does not inherit the web tools.** Tools registered by an extension are available to a child only if the agent loads that extension. Every stream that needs the web lists `extensions: npm:pi-ollama-cloud` and the two tool names.
- **A scripted workflow is the fragile path.** Direct calls, one per stream, failed less and reported better.
- **PDFs need curl and `pdftotext`.** The fetch tool reads HTML well and PDFs unevenly. Record an unfetchable page as unfetchable rather than guessing.
- **A stopped stream returns nothing.** Steer a stream to write its report before stopping it.
- **A report written after its agent file or the plan was edited still looks current.** The timestamp test cannot tell which instruction the run used, so `--stale <stream>` records it by hand, and the adjudicator gets the report marked with its date.
- **A launch reads the agent definitions the session began with.** After adding or editing a file in `.pi/agents/`, `/reload` first.
- **A relative `output:` never lands in the repository.** Give an absolute path.
- **Only one file can be bound as `output:`.** A second deliverable needs its path in the task text.
- **Section names drift.** `make review-check` catches a heading whose label is gone or a section no stream claims; run it after every restructuring.
- **Line numbers rot within a commit.** Reports that cite a line are unusable after the first batch of fixes. The patch list's verbatim anchor is what survives: it either matches once, or the finding is stale.
- **A new note with no plan is invisible.** Adding `.pi/plans/<note>.yml` is the first step; `review-check` then proves every section has an owner.
- **The citation style prints no date for a `type: Web` entry.** Dates on those keys are maintenance metadata.

## 9. Definition of done

- [ ] `make check` exits clean.
- [ ] `make review-check NOTE=<note>` exits clean.
- [ ] The plan's source compiles and the PDF builds.
- [ ] Every stream in the run has a non-empty report in `review/<note>/streams/`, and every stream left out is named in the report's `## Not reviewed`.
- [ ] Every Critical finding has been checked against its source by the parent.
- [ ] Figures were rendered and looked at.
- [ ] A synthesis exists, and no current stream report is newer than it.
- [ ] `review/<note>/findings.yml` exists, every finding in the report has an entry, and every anchor was applied or is recorded as unapplied.
- [ ] `review/<note>/YYYY-MM-DD-report.md` and its `-remaining` file exist.
- [ ] The author has seen the report and decided what to apply.
- [ ] When everything is applied, `make review-clean NOTE=<note>` has deleted that note's directory.

## 10. Changing the set

To add or move a stream: edit the plan's `streams`, give the sections it owns, and run `make review-check NOTE=<note>`. To add a note: copy a plan, set `note`, `title`, `source`, `files`, `globs`, list its streams, and add an agent for each stream it does not share. The whole-document streams (`prose`, `consistency`, `references`, `figures`) are shared by both notes and need no copy.

To add a stream kind, copy the closest agent file, change `name`, `description`, the scope paragraph and the "Watch for" paragraph, and set `model` and `thinking` from the policy in section 1. Do not let two streams audit the same claim: the adjudicator will then spend its budget repeating one of them.

The agents live in the repository, so they travel with it and are deleted with `.pi/`. They are read at session start, so `/reload` after adding or renaming one.
