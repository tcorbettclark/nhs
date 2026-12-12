#!/usr/bin/env python3
"""Check that a review plan still covers its note.

The plan names each stream's sections by `sec-` label, never by heading, so a
rename of a heading never touches a stream and this check still passes. It
fails when:

  * a top-level section has no `sec-` label,
  * a top-level section is claimed by no stream,
  * a stream names a label its note does not define,
  * a stream names an agent file that does not exist,
  * a stream is neither a set of sections nor a whole-document stream,
  * a plan file or glob does not exist.

Run it before a review and after any restructuring of a note:

  python3 tools/review_coverage.py --note nhs-patient-records
"""

import argparse
import sys
from pathlib import Path

import review_plan

ROOT = review_plan.ROOT
AGENTS = ROOT / ".pi" / "agents"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--note", default=review_plan.DEFAULT,
                        help=f"plan under .pi/plans/ (default {review_plan.DEFAULT})")
    args = parser.parse_args()

    plan = review_plan.load(args.note)
    source = ROOT / plan["source"]
    if not source.exists():
        print(f"review-check: no source at {source}")
        return 1

    found = review_plan.headings(source.read_text(encoding="utf-8"))
    labels = {item["label"] for item in found if item["label"]}
    top = [item for item in found if item["level"] == "top"]

    problems = []

    claimed = []
    owned = {}
    for name in review_plan.names(plan):
        for path in plan["streams"][name].get("owns", []):
            if not (ROOT / path).exists():
                problems.append(f".pi/plans/{args.note}.yml: `{name}` owns `{path}`, which does not exist")
            if path in owned:
                problems.append(
                    f".pi/plans/{args.note}.yml: `{path}` is owned by `{owned[path]}` and `{name}`"
                )
            owned[path] = name
        if review_plan.whole(plan, name):
            if review_plan.sections(plan, name):
                problems.append(f"{plan['path'].name}: `{name}` is both whole and sectioned")
            continue
        sections = review_plan.sections(plan, name)
        if not sections:
            problems.append(f"{plan['path'].name}: `{name}` has neither sections nor `whole: true`")
        for label in sections:
            if label not in labels:
                problems.append(f".pi/plans/{args.note}.yml: `{name}` names `{label}`, not in {plan['source']}")
            claimed.append(label)
        agent = AGENTS / f"{review_plan.agent(plan, name)}.md"
        if not agent.exists():
            problems.append(f".pi/plans/{args.note}.yml: `{name}` uses {agent.name}, which does not exist")

    for item in top:
        if item["label"] is None:
            problems.append(
                f"{plan['source']}:{item['line']}: `= {item['title']}` has no sec- label, and plans address sections by label"
            )
        elif item["label"] not in claimed:
            problems.append(
                f"{plan['source']}:{item['line']}: `= {item['title']}` ({item['label']}) is in no stream's scope"
            )

    for name in plan["files"]:
        if not (ROOT / name).exists():
            problems.append(f".pi/plans/{args.note}.yml: file `{name}` does not exist")
    for pattern in plan["globs"]:
        if not list(ROOT.glob(pattern)):
            problems.append(f".pi/plans/{args.note}.yml: glob `{pattern}` matches nothing")

    if problems:
        print(f"review-check failed, {len(problems)} problem(s):")
        for problem in problems:
            print(f"  {problem}")
        return 1

    sectioned = sum(1 for name in review_plan.names(plan) if not review_plan.whole(plan, name))
    whole = len(review_plan.names(plan)) - sectioned
    print(
        f"review-check ok: {plan['note']}, {len(top)} sections, {len(labels)} labels, "
        f"{sectioned} section streams, {whole} whole-document streams, {len(owned)} owned files"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
