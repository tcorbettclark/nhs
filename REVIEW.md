# How to run the thorough review

A repeatable review of this note against its sources, its house rules and itself. Twelve agents are defined in `.pi/agents/`, one per stream. This file is the procedure; the agent files hold the scope and the audit method.

Nothing here is specific to one month, so the file does not date. Record each run's findings in `review/YYYY-MM-DD-report.md` and its open items in `review/YYYY-MM-DD-remaining.md`.

## 1. Model policy

Two models, both from the `ollama-cloud` provider. The model is pinned in each agent file; a launch can override it with `model:` but should not need to.

| Model | Use | Streams |
| --- | --- | --- |
| `ollama-cloud/glm-5.4` | Deep analysis across the whole document at once, and the grading that overrules a stream. Expensive, so used sparingly. | `review-consistency`, `review-adjudicator` |
| `ollama-cloud/deepseek-v4.1-flash` | Quality work that is bounded: fetch, find the passage, quote, judge, apply a checklist, inspect one drawing at a time. Cheap. | the other ten |

Two of twelve streams use the expensive model, and each does something the cheap model cannot: hold the whole document in view at once, and overrule a stream that got a claim wrong. A fetch-and-quote stream never needs it, and neither does a figure check, which is one drawing at a time against a written convention.

Thinking level follows what a stream has to infer, not how long its scope is. `high` on the cheap model where the work requires multi-step reasoning across documents or a high volume of judgement:

| Level | Streams | Why |
| --- | --- | --- |
| `high` | `review-rights`, `review-systems`, `review-plumbing`, `review-activities`, `review-prose`, `review-figures` | Law chains (which instrument inserted what, what is in force); arithmetic and derived counts against a published table; retention and transience read out of a specification; twelve rules applied to every sentence; a drawing judged against a convention. At `medium` these streams re-read and stop early; the findings that are hard to see come from following a chain to its end. |
| `medium` | `review-app`, `review-nations`, `review-initiatives`, `review-glossary`, `review-references` | Locate the passage, compare it with one sentence, judge one fact. The volume is large but each judgement is small, and a higher level mostly buys re-reading. |
| `high` | `review-consistency`, `review-adjudicator` | Both hold the whole document, or the whole set of reports, at once. Do not raise these to `xhigh` or `max` without a reason: the cost rises faster than the quality here, and the stream scope is the better lever.

If the budget is tight, in this order: run a subset of the streams (section 5) rather than all eleven; lower the `high` streams above to `medium`, starting with `review-prose`, which reads the most; run the section streams over two or three sections rather than all of them.

Do not drop the adjudicator to save money. It is one run, it is where duplication and wrong verdicts are removed, and without it the reports are raw. Every stream that is not run becomes a line under `## Not reviewed`; a graded report over nine streams is worth more than eleven ungraded ones.

## 2. The streams

Each agent has a narrow scope, chosen so that two streams never audit the same claim. Sections are named by heading and label, not line number, so the streams survive edits.

| Agent | Scope | Tables and figures | Model |
| --- | --- | --- | --- |
| `review-app` | `The NHS App` and its subsections, to the end of the release history | `nhsapp.csv`, `hospital.csv`, `appsources.csv`, `platforms.csv` (App row), `fig-app` | flash |
| `review-rights` | `Patients' rights and supplier obligations`: the lead, `Automatic online access`, `Who owes the right` | none | flash |
| `review-systems` | `Major systems holding patient data today` (all subsections), `Outages and ransomware attacks` | `platforms.csv`, `primary.csv`, `epr.csv`, `categories.csv`, `fig-counts` | flash |
| `review-activities` | `Routine activities` in full, the step tables, the inferred markings, and the map's node ids | `nodes.csv`, `figs/palette.typ`, `figs/fig-plumbing.typ` | flash |
| `review-plumbing` | `Stores, copies, indexes, transfers and portals` to `Relevant specifications` | `stores.csv`, `copies.csv`, `indexes.csv`, `pipes.csv`, `interfaces.csv`, `fig-plumbing` | flash |
| `review-nations` | `The devolved nations`, `What reaches suppliers` (the subsection labelled `sec-obligations`) | `nations.csv`, `obligations.csv` | flash |
| `review-initiatives` | `Patient data standards`, `Recent and current initiatives`, `Summary` | `standards.csv` | flash |
| `review-glossary` | `data/glossary.csv` against its `cite` column; term coverage in the prose; the type legend | `glossary.csv` | flash |
| `review-references` | `refs.yml`, every key: metadata, link health, currency, better sources, uncited keys | `refs.yml` | flash |
| `review-prose` | The whole document against `VOICE.md` for prose and `AGENTS.md` for citations, formatting, initialisms | every CSV cell and figure caption | flash |
| `review-consistency` | The document against itself: repeated numbers, cross-references, tables against prose, figures against prose, Summary against body, terminology drift | all | glm |
| `review-figures` | Render every figure, look at it, check the drawing conventions and agreement with the prose | all figures | flash |
| `review-adjudicator` | Read every stream report; de-duplicate; check each high-priority finding and each disagreement between streams against the source; sort findings into mechanical, judgement and source; write the report and the patch list | the reports | glm |
| `review-diff` | Optional, after applying: read the diff and the patch list, and check each finding was applied as intended and none introduced a fault | the diff | flash |

What the set covers between them: every cited claim, every reference, the prose rules, the glossary, consistency, and the figures. What it does not cover, and cannot: a claim whose source does not exist, and a judgement about what the note should argue.

Four artefacts more than one stream can see, so each question about them has one owner:

| Artefact | Owner | The other stream |
| --- | --- | --- |
| `data/platforms.csv` | `review-systems` for every row | `review-app` owns the NHS App row |
| `refs.yml`: metadata, links, currency, better sources | `review-references` | a section stream says only that a key does not support the claim it is cited for |
| A figure's agreement with its section's prose | the section stream that owns the section | `review-figures` owns the rendered drawing |
| `data/glossary.csv` | `review-glossary` | `review-prose` owns the expansion as written in the sentence |

Everything else has one stream. A stream that reports outside its ownership is telling the adjudicator something the owner already covers, and the adjudicator drops it unless the owner's report did not.

## 3. Sequence

Two phases. The first costs most and can be spread over several sessions; the second is one run and can be repeated. Neither replaces the other: without the synthesis nothing has been de-duplicated, nothing has been checked against a source a second time, and the gaps are not written down.

### A. Streams

0. **Preconditions.** Working tree understood (`git status`), `make check`, `make review-check` and `typst compile nhs-patient-records.typ` pass, and the PDF builds. `review-check` fails when a top-level section is in no stream's scope or a stream names a label the note no longer has. `mkdir -p review/streams` so the audit trail has a home. If the note does not build, fix that first; the streams read the source, but the figures stream needs to compile them.
1. **Baseline.** The parent runs `make check`, `typst compile nhs-patient-records.typ /tmp/base.pdf` and notes the page count. Both must exit clean before a review is worth the tokens.
2. **Choose the set.** `make review-status` lists each stream as current, stale, failed or missing, and prints the launch calls for the ones that need running. Run them all on a first review, and a subset afterwards (section 5). Run the listed calls in one turn, `async` (the default), one call each. They are independent, so they run together.
3. **Wait.** The harness wakes the session as each finish. Do not poll, do not sleep, do not call a wait tool for native children. Each stream was told to use best endeavours: two attempts per source, then record what was tried, mark the claim unverified and move on.
4. **Record what came back.** `make review-status` again. A stream that failed says so and is not silently rerun; a stream that is current is kept. Stop here unless the synthesis is wanted now.

### B. Synthesis

5. **Adjudicate.** When the author asks, or when the set is complete and the author has decided what to do about the stale reports: `python3 tools/review_status.py --adjudicate`, which prints the call over every current report, names the streams left out, picks a report path that cannot overwrite an earlier synthesis of the same day, and says whether the last synthesis is already out of date. The synthesis is the only step that grades, de-duplicates, re-checks a Critical finding against its source and writes down what was not reviewed.
6. **Parent verification, at string level.** For every Critical finding, fetch the cited source and check that the quoted words occur in it, character for character. This is a grep, not a re-reading: the adjudicator has already judged support, and a third semantic pass adds nothing. What a grep adds is the failure a model makes and a string match cannot — a quotation from a different page of the same document, or the right words under the wrong publisher. Where a host blocks curl, confirm the fact from two independent sources rather than accepting the stream's quotation.
7. **Check the two files.** The adjudicator writes both. Confirm they are in `review/` rather than the session's artifact directory, that the remaining-items file is not a duplicate of the report, and that every Critical from a stream appears somewhere.
8. **Stop and present.** No edit to the note until the author has read the report. This is the rule for the whole repository, not just this note.
9. **Apply from the patch list.** Once the author has decided, `make review-apply` applies every `mechanical` finding whose anchor is still verbatim and unique, running `make check`, `make review-check` and `typst compile` after each; anything whose anchor has moved is reported, never guessed. `make review-quotes` checks each quotation against its page. Apply `judgement` findings one at a time, in the author's words.
10. **Check the application, optionally.** `make review-diff` runs one cheap stream over the diff: does each finding land as intended, and did any fix introduce a fault. Do it when the batch was large; skip it when it was three edits.
11. **Figures last.** A figure change needs a render and a look, not a text check.
12. **Delete the review.** `make review-clean` when everything is applied. The review is scratch; the note is the master. What must survive is the note, the commits that carry it, and anything the author still has to decide, which belongs in the remaining-items file until it is closed.

## 4. Launch recipe

One call per stream, all in one turn:

```text
subagent({
  agent: "review-rights",
  cwd: "/Users/tcorbettclark/Projects/nhs",
  label: "Review rights stream",
  output: "/Users/tcorbettclark/Projects/nhs/review/streams/rights.md",
  task: "Run your stream. Today is <YYYY-MM-DD>. Report to the path given."
})
```

The `output` path is absolute on purpose. A relative path is routed into the session's artifact directory instead of the repository, so the reports never reach `review/`.

Before each call, record the revision the stream is reviewing, so a report cannot look current after the note has moved:

```text
git rev-parse --short HEAD > review/streams/rights.rev
```

`review-status` compares that file with `HEAD` and marks the report stale when they differ, which no timestamp can do.

The eleven streams, with the label and the path each writes under the repository root. Prefix each `output` with the repository root, as in the call above.

| `agent` | `label` | `output` |
| --- | --- | --- |
| `review-app` | Review App stream | `review/streams/app.md` |
| `review-rights` | Review rights stream | `review/streams/rights.md` |
| `review-systems` | Review systems stream | `review/streams/systems.md` |
| `review-plumbing` | Review plumbing stream | `review/streams/plumbing.md` |
| `review-nations` | Review nations stream | `review/streams/nations.md` |
| `review-initiatives` | Review initiatives stream | `review/streams/initiatives.md` |
| `review-glossary` | Review glossary stream | `review/streams/glossary.md` |
| `review-references` | Review references stream | `review/streams/references.md` |
| `review-prose` | Review prose stream | `review/streams/prose.md` |
| `review-consistency` | Review consistency stream | `review/streams/consistency.md` |
| `review-figures` | Review figures stream | `review/streams/figures.md` |

Then, after the streams, one call, with every report path named in the task, the patch list path, and the report bound as output:

```text
subagent({
  agent: "review-adjudicator",
  cwd: "/Users/tcorbettclark/Projects/nhs",
  label: "Adjudicate review",
  output: "/Users/tcorbettclark/Projects/nhs/review/<YYYY-MM-DD>-report.md",
  task: "Consolidate <the absolute path of every current report, one per line, as review-status prints them>. Not run in this review, record as not reviewed: <the streams left out>. Write the patch list to /Users/tcorbettclark/Projects/nhs/review/findings.yml and the remaining-items file to /Users/tcorbettclark/Projects/nhs/review/<YYYY-MM-DD>-remaining.md."
})
```

The `task` is deliberately short. Scope, method and output format live in the agent file, so a run is reproducible and two runs are comparable. The adjudicator needs the two paths in the task because only one file can be bound as `output:`, and it needs the streams left out named, because it cannot tell a stream that was not run from one that was forgotten. `make review-status` prints this call with both lists filled in.

## 5. Partial runs

A review is a subset whenever some reports are current and some are not. This is the normal second and later run, and the normal answer to a tight budget.

The mechanism is `make review-status`, which compares each report's timestamp with the newest source file and that stream's own agent file:

| State | Meaning |
| --- | --- |
| current | written after the last change to anything it audits |
| stale | the note or its agent file changed underneath it |
| failed | the report holds the launcher's failure text, not a review |
| missing | never run |

`make review-status` prints the calls for the streams that are `stale`, `failed` or `missing`. Choose the set with `--only` and `--skip`:

```text
python3 tools/review_status.py --skip app,figures
python3 tools/review_status.py --only prose,consistency
```

Then launch those calls and, when they land, the adjudicator.

The two layers are separate. A subagent stream is work: it reads the note and its sources and writes one report. The adjudicator is assembly: it reads reports, and it reads the ones **named in its task**, never a glob, so a report from an earlier run cannot leak in and a report you skipped cannot be forgotten. `review-status` builds that list from the table, so the rule is mechanical rather than remembered.

| Report state | Reaches the adjudicator |
| --- | --- |
| current | always, whether or not it was rerun in this run |
| stale | only with `--with-stale`, marked with the date it was written |
| failed, missing | never; named under `## Not reviewed` |

`--stale <stream>` forces that verdict for a stream whose report looks current but was written under an older instruction, as when an agent file is edited while a run is in flight: the timestamps cannot see it, so the operator records it.

So skipping a stream costs nothing and loses nothing, provided its report is still current. A stale report is a judgement: rerun the stream if the note moved under it, or pass it marked as stale so the adjudicator can qualify what it grades. Either way, every stream not handed over is named in the task, so it appears in the report's `## Not reviewed` list and again in the remaining-items file. A gap that is written down is not a hidden gap.

Synthesis is its own step (`/adjudicate`, `review-status --adjudicate`), and it can be run as often as the reports change. One run is cheap next to the streams, so rerunning it is normal; rerunning all eleven streams because one report arrived is not. What is not normal is never synthesising: a pile of reports is not a review, and `review-status --adjudicate` says when a synthesis is due by comparing the last report's timestamp with every current stream report.

The two files are still written per run, so `review/<date>-report.md` may rest on reports from earlier dates. The `## Scope` section of the report says which.

**Asking for a run.** Two prompt templates, so the two phases are two commands. `.pi/prompts/review.md` makes `/review` run streams and stop; `.pi/prompts/adjudicate.md` makes `/adjudicate` synthesise what exists.

```text
/review                                every stream that is not current
/review --skip nations,figures         leave those two out
/review --only prose,consistency       these two only
/review --skip app focus on the App's release history

/adjudicate                            synthesise every current report
/adjudicate --with-stale               include stale reports, marked with their date
/adjudicate --only prose,consistency   grade only these two reports
/adjudicate --no-calls                 is a synthesis due? the table and the last report only
```

Plain English works if it names streams: "run the review, skip nations and figures", then "now adjudicate". Naming a report file does not: the set is chosen by stream, and `review-status` decides what is current. After editing a template, `/reload` so the command reappears.

## 6. Output conventions

- Stream reports: `review/streams/<stream>.md`, one per stream, overwritten by the next run of that stream, with `review/streams/<stream>.rev` holding the commit it was written at. Adjudicated report: `review/<YYYY-MM-DD>-report.md`, and `-2`, `-3` for a second synthesis the same day, so an earlier one is never overwritten. Open items: the matching `-remaining` file. Patch list: `review/findings.yml`.
- `findings.yml` is a list, one entry per finding: `id`, `kind` (mechanical, judgement, source), `priority`, `file`, `anchor`, `replacement`, `verdict`, and `quote` with `url` where the finding rests on a quotation. `tools/apply_findings.py` reads it and refuses an anchor that is not unique.
- The `review/` directory is untracked and gitignored, so it does not clutter `git status`. It is scratch: `make review-clean` deletes it once the findings are applied. The note and the commits are the record; a report that describes a note which no longer exists is not.
- An `output:` path on the launch is a top-level field of the call, not a member of `options`.
- Findings carry a severity: **Critical** (a reader would notice, or the claim is wrong), **Major** (weak, stale or inconsistent), **Minor** (wording). Each is marked **fix**, **consider** or **note**.

## 7. The evidence protocol

Fixed in the agent prompts, repeated here because it is the part that keeps a review honest.

Four verdicts, and no others. **Supported**: the source states it, and the report quotes the words. **Supported with caveat**: the source is weaker than the prose implies, and the report names the caveat. **Not found**: the source was fetched and does not contain it, and the report quotes the nearest text. **Contradicted**: the source says something else, and the report quotes it. Never a verdict from memory, and never a URL as evidence.

Quotations are checked character by character, including the source's own punctuation. Numbers, dates and the publishing organisation are checked against what the prose says. Where a count is derived, the arithmetic is shown. Where two publications of different dates differ slightly, the difference is noted once as time-sensitive and not chased.

## 8. Pitfalls recorded in the first two runs (December 2026)

- **A child session does not inherit the web tools.** Tools registered by an extension are available to a child only if the agent loads that extension. Every agent that needs the web lists `extensions: npm:pi-ollama-cloud` and the two tool names. Without it, the child can read the repository and nothing else. The built-in `evidence-auditor` role has this problem in this setup, which is why the streams define their own agents.
- **A scripted workflow is the fragile path.** Direct calls, one per stream, failed less and reported better. If a workflow is wanted, the script must be passed as one fenced `js workflow` block in the same turn as the call, or as `options.script`.
- **PDFs need curl and `pdftotext`.** The fetch tool reads HTML well and PDFs unevenly. Some hosts reject curl (the Isle of Man government site did); some PDFs have no text layer (the Future Health Intelligence report had none). Record those as unfetchable rather than guessing.
- **A stopped stream returns nothing.** Steer a stream to write its report before stopping it; a stop mid-run loses what it had read.
- **A report written after its agent file was edited still looks current.** The timestamp test cannot tell which instruction the run used, so `review-status --stale <stream>` records it by hand, and the adjudicator gets the report marked with its date.
- **A launch reads the agent definitions the session began with.** After adding or editing a file in `.pi/agents/`, `/reload` first; otherwise the launch resolves the old definition, or fails to find a new one.
- **A relative `output:` never lands in the repository.** It is resolved against the session's `subagent-artifacts` directory, so `output: "review/streams/app.md"` writes to `~/.pi/agent/sessions/.../subagent-artifacts/outputs/<run>/review/streams/app.md` and the review trail stays empty. Give an absolute path.
- **Only one file can be bound as `output:`.** The launcher writes that file and says so in the child's task. A second deliverable, such as the remaining-items list, needs its path in the task text, and the child needs the `write` tool to produce it.
- **Section names drift.** A stream's scope is written in headings, so a rename in `nhs-patient-records.typ` silently empties a stream. Before a run, check every heading named in an agent file still exists, and that every top-level section is claimed by exactly one stream. The setup check found `Outages and ransomware attacks` claimed by none and two scopes naming headings that had been renamed.
- **The repository `AGENTS.md` is inherited**, so the streams already know the house rules. Do not paste them into the task as well.
- **A stream that chases one host can run three times as long as the rest.** Nations spent 29 minutes on blocked downloads while the others finished in 10. Every stream now carries a best-endeavours instruction: two attempts per source, then record what was tried, mark the claim unverified and move on. A report that says what it could not check is worth more than a complete one that arrives last.
- **Editing an agent file mid-run changes nothing for the run in flight**, and the report written afterwards still looks current. Freeze the definitions for the duration; if one must change, rerun that stream rather than marking it stale afterwards.
- **Line numbers rot within a commit.** Reports that cite `nhs-patient-records.typ:123` are unusable after the first batch of fixes. The patch list's verbatim anchor is what survives: it either matches once, or the finding is stale.
- **The citation style prints no date for a `type: Web` entry.** Dates on those keys are maintenance metadata, not text. Retable an entry as `Article` or `Report` when its date should show.

## 9. Definition of done

- [ ] `make check` exits clean.
- [ ] `typst compile nhs-patient-records.typ` exits clean and the PDF builds.
- [ ] Every stream in the run has a non-empty report in `review/streams/`, and every stream left out is named in the report's `## Not reviewed`.
- [ ] Every Critical finding has been checked against its source by the parent.
- [ ] Figures were rendered and looked at.
- [ ] A synthesis exists, and no current stream report is newer than it.
- [ ] `review/findings.yml` exists, every finding in the report has an entry, and every anchor was applied or is recorded as unapplied.
- [ ] `review/YYYY-MM-DD-report.md` and its `-remaining` file exist, and the report's `## Not reviewed` list matches the streams without a report.
- [ ] The author has seen the report and decided what to apply.
- [ ] When everything is applied, `make review-clean` has deleted `review/`.

## 10. Changing the set

To add a stream, copy the closest agent file, change `name`, `description` and the scope paragraph, and set `model` from the policy in section 1. To split a stream that has grown too large, split by section rather than by task; to merge two, merge only if their sources do not overlap. Do not let two streams audit the same claim: the adjudicator will then spend its budget repeating one of them.

The agents live in the repository, so they travel with it and are deleted with `.pi/`. If they should apply to every project, move them to `~/.pi/agent/agents/` instead. Either way the file is read at session start, so `/reload` after adding or renaming one, and check that a launch by the new name resolves.
