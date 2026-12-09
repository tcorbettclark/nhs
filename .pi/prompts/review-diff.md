---
description: Check that a review's findings were applied as intended (optional step)
argument-hint: "<base commit>"
---
Check the application of the review, not the note. Optional step: run it when the findings have been applied and before presenting them.

Base revision: ${1:-HEAD~1}

1. `git status` and `git diff --stat ${1:-HEAD~1}..HEAD`. If the diff is empty, stop and say so.
2. Launch the `review-diff` agent with `cwd` this repository, `label: "Review the application"`, `output: review/streams/diff.md` (absolute path), and a task naming the base revision:
   "Run your stream against the diff `git diff ${1:-HEAD~1}..HEAD`. Today is <date>. Report to the path given."
3. When it lands, read the report and correct anything under "Applied but wrong" and "New faults introduced" yourself, one batch at a time, with `make check` and `typst compile` after each. Then note in the remaining-items file that the application was checked, and what changed.
4. Present the corrections, not the whole diff.
