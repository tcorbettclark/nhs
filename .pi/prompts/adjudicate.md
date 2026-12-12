---
description: Synthesise the current stream reports into one graded report and a remaining-items file
argument-hint: "[--note <note>] [--with-stale] [--stale a,b] [--only a,b]"
---
Synthesise the review of one note into one graded report and one remaining-items file, using the stream reports that already exist under `review/<note>/streams/`.

1. **See what there is.** Run `python3 tools/review_status.py --adjudicate $ARGUMENTS`. It prints the note and its plan, the last synthesis, whether any current report is newer than it, and the adjudicator call for every report the synthesis will cover. If no report is current, stop and say so.
2. **Say what is missing.** The tool's table is the truth about coverage. A stream it lists as `missing` or `failed` has no report; a `stale` one is in the call only with `--with-stale`. If more than a couple of streams are missing, say so and ask whether to run them first: a synthesis over four reports is a report about a partial review, and the author should choose that knowingly.
3. **Launch it.** Run the adjudicator call exactly as printed: the `output` path avoids overwriting an earlier synthesis of the same day, and the `task` names the reports, the plan, the findings path, the streams not in it and the remaining-items path. Do not add instructions the agent file already holds, and do not hand it a report path the call leaves out.
4. **Verify.** Read the report. Open the source for every Critical finding yourself: a stream or the adjudicator can misread a page. Downgrade or correct anything the evidence does not carry, and record the correction in your summary to the author.
5. **Present.** Give the Critical and Major findings, the `## Not reviewed` list, and the path of both files. Make no edit to the note, `refs.yml`, `data/` or `figs/` until the author has read it and decided.
