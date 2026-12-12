#!/usr/bin/env python3
"""Report the state of the review streams and print the calls still needed.

A stream's report is *current* when it was written at the revision the note is
now at, and after the newest source file it reads. The revision is read from
`review/streams/<stream>.rev`, which the launcher writes before it starts a
stream; without one the timestamp decides, as it always did. It is *stale* when the note changed underneath it, *missing* when it
was never run, and *failed* when the report holds the launcher's failure text.

Usage:
  python3 tools/review_status.py                 # all streams
  python3 tools/review_status.py --skip figures  # leave two streams out
  python3 tools/review_status.py --only prose    # one stream only
  python3 tools/review_status.py --no-calls      # the table alone
  python3 tools/review_status.py --adjudicate    # the synthesis call alone
  python3 tools/review_status.py --adjudicate --no-calls   # is a synthesis due?
  python3 tools/review_status.py --with-stale    # hand old reports to the adjudicator anyway
  python3 tools/review_status.py --stale figures # treat a report as stale by hand

`--stale` is for a report produced under an instruction that has since been
edited: the file is newer than its agent file, so no timestamp shows it.

A report is passed to the adjudicator by path, never by a glob, so what the
review covers is the list in the task. `--with-stale` adds the stale reports to
that list, marked with their date; without it they are recorded as not reviewed.
"""

import argparse
import subprocess
import sys
from datetime import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
STREAMS = ROOT / "review" / "streams"
AGENTS = ROOT / ".pi" / "agents"
SOURCE = ["nhs-patient-records.typ", "refs.yml", "theme.typ", "VOICE.md", "AGENTS.md"]
SOURCE_GLOBS = ["data/*.csv", "figs/*.typ"]
FAILURE = "Subagent run failed"


def source_files():
    paths = [ROOT / name for name in SOURCE]
    paths += [path for pattern in SOURCE_GLOBS for path in ROOT.glob(pattern)]
    return [path for path in paths if path.exists()]


def streams():
    # The synthesis and the optional diff check are not section streams: they
    # read reports or a diff, not the note.
    not_streams = {"review-adjudicator", "review-diff"}
    return sorted(
        path.stem for path in AGENTS.glob("review-*.md") if path.stem not in not_streams
    )


def head_rev():
    result = subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT,
                            capture_output=True, text=True)
    return result.stdout.strip() or None


def report_rev(name):
    rev_file = STREAMS / f"{name.replace('review-', '')}.rev"
    if not rev_file.exists():
        return None
    return rev_file.read_text().strip() or None


def newest_for(name):
    """The note's newest change, plus this stream's own agent file.

    A change to another stream's agent does not stale this report; a change to
    this one does, because it changes what the report was asked to do.
    """
    paths = source_files() + [AGENTS / f"{name}.md"]
    return max(path.stat().st_mtime for path in paths if path.exists())


def state(name, newest_source):
    report = STREAMS / f"{name.replace('review-', '')}.md"
    if not report.exists():
        return "missing", report, None
    text = report.read_text(encoding="utf-8", errors="replace")
    if FAILURE in text[:400]:
        return "failed", report, report.stat().st_mtime
    rev, head = report_rev(name), head_rev()
    if rev and head and rev != head:
        return "stale", report, report.stat().st_mtime
    if report.stat().st_mtime < newest_source:
        return "stale", report, report.stat().st_mtime
    return "current", report, report.stat().st_mtime


def call(name, root, today):
    out = STREAMS / f"{name.replace('review-', '')}.md"
    return (
        "subagent({\n"
        f'  agent: "{name}",\n'
        f'  cwd: "{root}",\n'
        f'  label: "Review {name.replace("review-", "")} stream",\n'
        f'  output: "{out}",\n'
        f'  task: "Run your stream. Today is {today}. Report to the path given."\n'
        "})"
    )


def next_report_paths(today):
    """A dated report path that does not overwrite an earlier synthesis.

    Two syntheses in one day are normal (after a first pass and after a rerun),
    so a taken name gains a counter rather than losing the earlier report.
    """
    counter = 1
    while True:
        suffix = "" if counter == 1 else f"-{counter}"
        report = ROOT / "review" / f"{today}-report{suffix}.md"
        remaining = ROOT / "review" / f"{today}-remaining{suffix}.md"
        if not report.exists() and not remaining.exists():
            return report, remaining
        counter += 1


def last_adjudication():
    """The newest synthesised report, or None."""
    reports = sorted(
        path
        for path in (ROOT / "review").glob("*-report*.md")
        if path.is_file()
    )
    return reports[-1] if reports else None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", default="", help="comma-separated stream names, without review-")
    parser.add_argument("--skip", default="", help="comma-separated stream names, without review-")
    parser.add_argument("--no-calls", action="store_true", help="print the table only")
    parser.add_argument(
        "--adjudicate",
        action="store_true",
        help="print the synthesis call only, not the stream calls",
    )
    parser.add_argument(
        "--stale",
        default="",
        help="comma-separated streams whose report is stale whatever its timestamp",
    )
    parser.add_argument(
        "--with-stale",
        action="store_true",
        help="pass stale reports to the adjudicator too, marked with their date",
    )
    args = parser.parse_args()

    names = streams()
    if not names:
        print("review-status: no review agents under .pi/agents/")
        return 1

    selected = names
    if args.only:
        wanted = {part.strip() for part in args.only.split(",") if part.strip()}
        selected = [name for name in names if name.replace("review-", "") in wanted]
        unknown = wanted - {name.replace("review-", "") for name in names}
        if unknown:
            print(f"review-status: unknown stream(s): {', '.join(sorted(unknown))}")
            return 1
    if args.skip:
        dropped = {part.strip() for part in args.skip.split(",") if part.strip()}
        unknown = dropped - {name.replace("review-", "") for name in names}
        if unknown:
            print(f"review-status: unknown stream(s): {', '.join(sorted(unknown))}")
            return 1
        selected = [name for name in selected if name.replace("review-", "") not in dropped]

    sources = source_files()
    newest_source = max(path.stat().st_mtime for path in sources)
    newest_name = max(sources, key=lambda path: path.stat().st_mtime).relative_to(ROOT)
    today = datetime.now().strftime("%Y-%m-%d")

    states = {name: state(name, newest_for(name)) for name in names}

    forced = {part.strip() for part in args.stale.split(",") if part.strip()}
    unknown = forced - {name.replace("review-", "") for name in names}
    if unknown:
        print(f"review-status: unknown stream(s): {', '.join(sorted(unknown))}")
        return 1
    for name in names:
        if name.replace("review-", "") in forced and states[name][0] == "current":
            states[name] = ("stale", states[name][1], states[name][2])

    print(f"note changed last in {newest_name} ({datetime.fromtimestamp(newest_source):%Y-%m-%d %H:%M})\n")
    print(f"{'stream':22} {'report':9}  {'at':9}  written")
    rows = []
    for name in selected:
        condition, _, written = states[name]
        when = f"{datetime.fromtimestamp(written):%Y-%m-%d %H:%M}" if written else "-"
        rev = report_rev(name) or "-"
        rows.append((name, condition))
        print(f"{name:22} {condition:9}  {rev:9}  {when}")

    to_run = [name for name, condition in rows if condition != "current"]
    current = [name for name in names if states[name][0] == "current"]
    stale = [name for name in names if states[name][0] == "stale"]

    # --only narrows what the synthesis covers; --skip does not, because a
    # stream you chose not to rerun still has a report worth grading.
    pool = [name for name in names if name in selected] if args.only else names
    handed = [name for name in pool if states[name][0] == "current"]
    if args.with_stale:
        handed += [name for name in pool if states[name][0] == "stale"]
    skipped = [name for name in names if name not in handed]

    print()
    if args.adjudicate:
        pass
    elif to_run:
        print(f"{len(to_run)} stream(s) to run: {', '.join(to_run)}\n")
        if not args.no_calls:
            for name in to_run:
                print(call(name, ROOT, today))
                print()
    else:
        print("every selected stream is current; no stream to run.\n")

    def labelled(name):
        report = STREAMS / f"{name.replace('review-', '')}.md"
        condition, _, written = states[name]
        if condition == "stale":
            return f"{report} (stale, written {datetime.fromtimestamp(written):%Y-%m-%d})"
        return str(report)

    report, remaining = next_report_paths(today)
    previous = last_adjudication()

    if args.adjudicate and previous:
        when = datetime.fromtimestamp(previous.stat().st_mtime)
        newer = [
            name
            for name in current
            if states[name][2] and states[name][2] > previous.stat().st_mtime
        ]
        print(f"last synthesis: {previous.relative_to(ROOT)} ({when:%Y-%m-%d %H:%M})")
        if newer:
            print(
                f"{len(newer)} current report(s) are newer than it, "
                f"so it is out of date: {', '.join(newer)}"
            )
        else:
            print("no current report is newer than it; a rerun would re-grade the same evidence")
        print()

    if not handed:
        print("No report is current, so there is nothing to adjudicate.")
        return 0

    if not args.no_calls:
        reports = ", ".join(labelled(name) for name in handed)
        print("Adjudicate over every report handed over, and name the streams not in it:")
        print()
        print(
            "subagent({\n"
            '  agent: "review-adjudicator",\n'
            f'  cwd: "{ROOT}",\n'
            '  label: "Adjudicate review",\n'
            f'  output: "{report}",\n'
            f'  task: "Consolidate {reports}. '
            f'Not run in this review, record as not reviewed: '
            f"{', '.join(skipped) or 'none'}. "
            f'Write the remaining-items file to {remaining}."\n'
            "})"
        )
        if stale and not args.with_stale:
            print()
            print(
                f"{len(stale)} stale report(s) left out: {', '.join(stale)}. "
                "Rerun the stream, or add --with-stale to pass them marked by date."
            )
    return 0


if __name__ == "__main__":
    sys.exit(main())
