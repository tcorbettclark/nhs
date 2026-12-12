#!/usr/bin/env python3
"""Apply a review's findings to the note, one asserted anchor at a time.

Reads `review/<note>/findings.yml`, which the adjudicator writes beside its report:

  - id: 15
    kind: mechanical          # mechanical | judgement | source
    priority: high            # high | normal, for ordering only
    file: nhs-patient-records.typ
    anchor: "It was dismantled in 2011 having cost £9.8"
    replacement: "It was dismantled in 2011, with a forecast cost of £9.8"
    verdict: Contradicted
    quote: "a total forecast cost of £9.8 billion"     # optional, for verify_quotes
    url: "https://..."                                  # optional
    streams: [systems]

An anchor must occur exactly once in its file. Anything else is a failure, not
a guess: the note has moved since the finding was written, and the finding is
stale rather than applicable.

  python3 tools/apply_findings.py --dry-run
  python3 tools/apply_findings.py                    # mechanical findings
  python3 tools/apply_findings.py --only 15-22,40
  python3 tools/apply_findings.py --kind judgement   # with care
  python3 tools/apply_findings.py --no-checks
  python3 tools/apply_findings.py --note nhs-app-extension
"""

import argparse
import re
import subprocess
import sys
from pathlib import Path

import review_plan

ROOT = review_plan.ROOT


def findings_path(note):
    return ROOT / "review" / note / "findings.yml"


def load(note):
    try:
        import yaml
    except ImportError:
        sys.exit("apply_findings: PyYAML is required")
    path = findings_path(note)
    if not path.exists():
        sys.exit(f"apply_findings: no findings file at {path}")
    data = yaml.safe_load(path.read_text())
    if not isinstance(data, list):
        sys.exit("apply_findings: findings.yml must be a list")
    return data


def parse_ids(spec):
    ids = set()
    for part in filter(None, (p.strip() for p in spec.split(","))):
        if "-" in part:
            lo, hi = part.split("-", 1)
            ids.update(range(int(lo), int(hi) + 1))
        else:
            ids.add(int(part))
    return ids


def run_checks(note, plan):
    checks = [
        ["make", "check"],
        ["make", "review-check", f"NOTE={note}"],
        ["typst", "compile", plan["source"], "/tmp/review-apply.pdf"],
    ]
    for command in checks:
        result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True)
        if result.returncode != 0:
            return f"{' '.join(command)}\n{result.stdout[-1500:]}{result.stderr[-1500:]}"
    return None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kind", default="mechanical", choices=["mechanical", "judgement", "source", "all"])
    parser.add_argument("--only", default="", help="ids, or ranges like 15-22,40")
    parser.add_argument("--dry-run", action="store_true")
    parser.add_argument("--no-checks", action="store_true")
    parser.add_argument("--note", default=review_plan.DEFAULT,
                        help=f"plan under .pi/plans/ (default {review_plan.DEFAULT})")
    args = parser.parse_args()

    plan = review_plan.load(args.note)
    findings = load(args.note)
    wanted = parse_ids(args.only) if args.only else None
    selected = [
        f for f in findings
        if (args.kind == "all" or f.get("kind") == args.kind)
        and (wanted is None or int(f["id"]) in wanted)
    ]
    if not selected:
        print("apply_findings: nothing selected")
        return 0

    failed, applied, skipped = [], [], []
    for f in sorted(selected, key=lambda f: (f["file"], int(f["id"]))):
        path = ROOT / f["file"]
        anchor, replacement = f.get("anchor"), f.get("replacement")
        if not anchor or replacement is None:
            skipped.append((f["id"], "no anchor or replacement"))
            continue
        if not path.exists():
            failed.append((f["id"], f"{f['file']} does not exist"))
            continue
        text = path.read_text()
        count = text.count(anchor)
        if count != 1:
            failed.append((f["id"], f"anchor occurs {count} times in {f['file']}: {anchor[:60]!r}"))
            continue
        if args.dry_run:
            applied.append((f["id"], f["file"]))
            continue
        path.write_text(text.replace(anchor, replacement, 1))
        applied.append((f["id"], f["file"]))
        if not args.no_checks:
            problem = run_checks(args.note, plan)
            if problem:
                path.write_text(text)
                applied.pop()
                failed.append((f["id"], f"reverted, checks failed:\n{problem}"))
                break

    print(f"\napplied {len(applied)}, failed {len(failed)}, skipped {len(skipped)}"
          f"{' (dry run)' if args.dry_run else ''}")
    for i, where in applied:
        print(f"  ok   {i:>4}  {where}")
    for i, why in skipped:
        print(f"  skip {i:>4}  {why}")
    for i, why in failed:
        print(f"  FAIL {i:>4}  {why}")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
