---
description: Run review streams (subagents) and write their reports; no synthesis
argument-hint: "[--note <note>] [--only a,b | --skip a,b] [focus for this run]"
---
Run review streams for this repository by REVIEW.md. This step produces stream reports and stops; it does not write the graded report. That is `/adjudicate`, and it is a separate decision.

Arguments: $ARGUMENTS
(Empty means: the default note, and every stream whose report is not current. `--note <note>` chooses `.pi/plans/<note>.yml`.)

1. **Preconditions.** Run `python3 tools/review_status.py $ARGUMENTS --no-calls` first: it prints the note, its source and its plan. Then `make check`, `make review-check NOTE=<note>`, and a compile of the plan's `source`. If any fails, report it and stop.
2. **Choose the set.** Run `python3 tools/review_status.py $ARGUMENTS` and pass `--only` or `--skip` through unchanged. Other arguments are a focus for this run, not a filter. If any stream is `stale` and the arguments do not say what to do, ask which: rerun it, or keep its report and record it as stale with `--stale`.
3. **Launch.** Run the calls it prints, one per stream, all in one turn, async. Do not launch a stream whose report is current. Do not rewrite a printed call: the absolute `output` path, the agent name and the sections are fixed. Add the focus, if any, as one extra sentence in `task`.
4. **Wait, then report.** The harness wakes you as each stream finishes. When the last one lands, run `python3 tools/review_status.py $ARGUMENTS` once more and present its table, plus one line per report saying whether it was written or failed. A failed stream: say so, and do not silently rerun it.
5. **Stop here.** Do not launch the adjudicator unless the author asked for it in this request. Do not edit the note, `refs.yml`, `data/` or `figs/`.
