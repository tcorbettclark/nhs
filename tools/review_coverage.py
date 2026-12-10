#!/usr/bin/env python3
"""Check that the review streams still cover the note.

A stream names a section by its heading or by the section's own `sec-` label,
so a rename in `main.typ` does not silently empty a stream as long as the
stream holds the label. This script fails when:

  * a top-level section in `main.typ` is named by no stream, or
  * a stream names a `sec-` label that `main.typ` does not define.

Run it before a review and after any restructuring of the note.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
AGENTS = ROOT / ".pi" / "agents"


def main() -> int:
    text = (ROOT / "main.typ").read_text(encoding="utf-8")

    sections = []  # (title, label or None, line number)
    for number, line in enumerate(text.splitlines(), start=1):
        # A top-level heading may sit inside a page block: the map page is
        # landscape, and its heading belongs with the plate.
        if re.match(r"^\s*= ", line):
            title = line.split("=", 1)[1].strip()
            label = re.search(r"<(sec-[a-z0-9-]+)>", title)
            sections.append((title.split("<")[0].strip(), label and label.group(1), number))

    labels = set(re.findall(r"<(sec-[a-z0-9-]+)>", text))
    figures = {path.stem for path in (ROOT / "figs").glob("fig-*.typ")}

    # The synthesis and the optional diff check audit reports, not sections.
    not_streams = {"review-adjudicator", "review-diff"}
    agents = {}
    for path in sorted(AGENTS.glob("review-*.md")):
        if path.stem in not_streams:
            continue
        body = path.read_text(encoding="utf-8")
        scope = body.split("---", 2)[-1]
        agents[path.stem] = scope

    if not agents:
        print("review-check: no review agents found under .pi/agents/")
        return 1

    problems = []

    for title, label, number in sections:
        claimed = []
        for name, body in agents.items():
            quoted = title.lower() in body.lower()
            labelled = label is not None and label in body
            if quoted or labelled:
                claimed.append(name)
        if not claimed:
            if label is None:
                reason = "has no label, and no stream quotes the heading"
            else:
                reason = f"({label}) is in no stream's scope"
            problems.append(f"main.typ:{number}: `= {title}` {reason}")

    for name, body in agents.items():
        for label in set(re.findall(r"\b(sec-[a-z0-9-]+)\b", body)):
            if label not in labels:
                problems.append(f".pi/agents/{name}.md: names label `{label}`, not in main.typ")
        for fig in set(re.findall(r"\b(fig-[a-z0-9-]+)\b", body)):
            if fig not in figures:
                problems.append(f".pi/agents/{name}.md: names figure `{fig}`, not in figs/")

    if problems:
        print(f"review-check failed, {len(problems)} problem(s):")
        for problem in problems:
            print(f"  {problem}")
        return 1

    print(f"review-check ok: {len(sections)} sections, {len(labels)} labels, {len(agents)} streams")
    return 0


if __name__ == "__main__":
    sys.exit(main())
