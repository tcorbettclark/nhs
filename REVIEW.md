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
| `high` | `review-rights`, `review-systems`, `review-plumbing`, `review-prose`, `review-figures` | Law chains (which instrument inserted what, what is in force); arithmetic and derived counts against a published table; retention and transience read out of a specification; twelve rules applied to every sentence; a drawing judged against a convention. These are where the December run's subtlest findings came from. |
| `medium` | `review-app`, `review-nations`, `review-initiatives`, `review-glossary`, `review-references` | Locate the passage, compare it with one sentence, judge one fact. The volume is large but each judgement is small, and a higher level mostly buys re-reading. |
| `high` | `review-consistency`, `review-adjudicator` | Both hold the whole document, or the whole set of reports, at once. Do not raise these to `xhigh` or `max` without a reason: the cost rises faster than the quality here, and the stream scope is the better lever.

If the budget is tight, in this order: drop `review-adjudicator` and consolidate the reports in the parent session; lower the `high` streams above to `medium`, starting with `review-prose`, which reads the most; run the evidence streams for two or three sections rather than all six.

## 2. The streams

Each agent has a narrow scope, chosen so that two streams never audit the same claim. Sections are named by heading and label, not line number, so the streams survive edits.

| Agent | Scope | Tables and figures | Model |
| --- | --- | --- | --- |
| `review-app` | `The NHS App` and its subsections | `nhsapp.csv`, `hospital.csv`, `appsources.csv`, `platforms.csv` (App row), `fig-app` | flash |
| `review-rights` | `Patients' rights to access their data`, `Automatic online access` | none | flash |
| `review-systems` | `Major systems holding patient data today`, `Counts of systems, products and instances` | `platforms.csv`, `primary.csv`, `epr.csv`, `categories.csv`, `fig-counts` | flash |
| `review-plumbing` | `Stores, copies, indexes, transfers and portals` to `Relevant specifications` | `stores.csv`, `copies.csv`, `indexes.csv`, `pipes.csv`, `interfaces.csv`, `fig-booking`, `fig-prescription`, `fig-plumbing` | flash |
| `review-nations` | `The devolved nations`, `Obligations of technology providers` | `nations.csv`, `obligations.csv` | flash |
| `review-initiatives` | `Patient data standards`, `Recent and current initiatives`, `Summary` | `standards.csv` | flash |
| `review-glossary` | `data/glossary.csv` against its `cite` column; term coverage in the prose; the type legend | `glossary.csv` | flash |
| `review-references` | `refs.yml`, every key: metadata, link health, currency, better sources, uncited keys | `refs.yml` | flash |
| `review-prose` | The whole document against `VOICE.md` for prose and `AGENTS.md` for citations, formatting, initialisms | every CSV cell and figure caption | flash |
| `review-consistency` | The document against itself: repeated numbers, cross-references, tables against prose, figures against prose, Summary against body, terminology drift | all | glm |
| `review-figures` | Render every figure, look at it, check the drawing conventions and agreement with the prose | all figures | flash |
| `review-adjudicator` | Read every stream report; de-duplicate; verify each Critical and Contradicted finding; grade; write the two output files | the reports | glm |

What the set covers between them: every cited claim, every reference, the prose rules, the glossary, consistency, and the figures. What it does not cover, and cannot: a claim whose source does not exist, and a judgement about what the note should argue.

## 3. Sequence

0. **Preconditions.** Working tree understood (`git status`), `make check` and `typst compile main.typ` pass, and the PDF builds. If the note does not build, fix that first; the streams read the source, but the figures stream needs to compile them.
1. **Baseline.** The parent runs `make check`, `typst compile main.typ /tmp/base.pdf` and notes the page count. Both must exit clean before a review is worth the tokens.
2. **Launch the eleven stream agents** in one turn, one call each, `async` (the default), each with an output path. They are independent, so they run together.
3. **Wait.** The harness wakes the session as each finishes. Do not poll, do not sleep, do not call a wait tool for native children.
4. **Launch the adjudicator** once the last stream reports, passing it the paths of the reports.
5. **Parent verification.** Read the adjudicator's report, then open the source for every Critical finding yourself. A stream can be wrong; in the December 2026 run, two "contradicted" claims were correct and one was a quotation of a different page.
6. **Write the run's two files** in `review/`: the graded report and the remaining-items file.
7. **Stop and present.** No edit to the note until the author has read the report. This is the rule for the whole repository, not just this note.
8. **Apply in batches** when the author decides: one batch per section or theme, `make check` and `typst compile` after each, and record each decision in the remaining-items file.
9. **Figures last.** A figure change needs a render and a look, not a text check.

## 4. Launch recipe

One call per stream, all in one turn:

```text
subagent({
  agent: "review-rights",
  cwd: "/Users/tcorbettclark/Projects/nhs",
  label: "Review rights stream",
  output: "review/streams/rights.md",
  task: "Run your stream. Today is <YYYY-MM-DD>. Report to the path given."
})
```

Then, after the streams:

```text
subagent({
  agent: "review-adjudicator",
  cwd: "/Users/tcorbettclark/Projects/nhs",
  label: "Adjudicate review",
  output: "review/<YYYY-MM-DD>-report.md",
  task: "Consolidate these reports: review/streams/app.md, ... Write the report and a remaining-items file."
})
```

The `task` is deliberately short. Scope, method and output format live in the agent file, so a run is reproducible and two runs are comparable.

## 5. Output conventions

- Stream reports: `review/streams/<stream>.md`. Adjudicated report: `review/<YYYY-MM-DD>-report.md`. Open items: `review/<YYYY-MM-DD>-remaining.md`.
- The `review/` directory is untracked. Keep the reports for the life of the note; they are the audit trail.
- An `output:` path on the launch is a top-level field of the call, not a member of `options`.
- Findings carry a severity: **Critical** (a reader would notice, or the claim is wrong), **Major** (weak, stale or inconsistent), **Minor** (wording). Each is marked **fix**, **consider** or **note**.

## 6. The evidence protocol

Fixed in the agent prompts, repeated here because it is the part that keeps a review honest.

Four verdicts, and no others. **Supported**: the source states it, and the report quotes the words. **Supported with caveat**: the source is weaker than the prose implies, and the report names the caveat. **Not found**: the source was fetched and does not contain it, and the report quotes the nearest text. **Contradicted**: the source says something else, and the report quotes it. Never a verdict from memory, and never a URL as evidence.

Quotations are checked character by character, including the source's own punctuation. Numbers, dates and the publishing organisation are checked against what the prose says. Where a count is derived, the arithmetic is shown. Where two publications of different dates differ slightly, the difference is noted once as time-sensitive and not chased.

## 7. Pitfalls recorded from the first run (December 2026)

- **A child session does not inherit the web tools.** Tools registered by an extension are available to a child only if the agent loads that extension. Every agent that needs the web lists `extensions: npm:pi-ollama-cloud` and the two tool names. Without it, the child can read the repository and nothing else. The built-in `evidence-auditor` role has this problem in this setup, which is why the streams define their own agents.
- **A scripted workflow is the fragile path.** Direct calls, one per stream, failed less and reported better. If a workflow is wanted, the script must be passed as one fenced `js workflow` block in the same turn as the call, or as `options.script`.
- **PDFs need curl and `pdftotext`.** The fetch tool reads HTML well and PDFs unevenly. Some hosts reject curl (the Isle of Man government site did); some PDFs have no text layer (the Future Health Intelligence report had none). Record those as unfetchable rather than guessing.
- **A stopped stream returns nothing.** Steer a stream to write its report before stopping it; a stop mid-run loses what it had read.
- **The repository `AGENTS.md` is inherited**, so the streams already know the house rules. Do not paste them into the task as well.

## 8. Definition of done

- [ ] `make check` exits clean.
- [ ] `typst compile main.typ` exits clean and the PDF builds.
- [ ] Every stream has either a report or a recorded reason it failed.
- [ ] Every Critical finding has been checked against its source by the parent.
- [ ] Figures were rendered and looked at.
- [ ] `review/YYYY-MM-DD-report.md` and `review/YYYY-MM-DD-remaining.md` exist.
- [ ] The author has seen the report and decided what to apply.

## 9. Changing the set

To add a stream, copy the closest agent file, change `name`, `description` and the scope paragraph, and set `model` from the policy in section 1. To split a stream that has grown too large, split by section rather than by task; to merge two, merge only if their sources do not overlap. Do not let two streams audit the same claim: the adjudicator will then spend its budget repeating one of them.

The agents live in the repository, so they travel with it and are deleted with `.pi/`. If they should apply to every project, move them to `~/.pi/agent/agents/` instead.
