#!/usr/bin/env python3
"""Check the node ids of the map against the activity tables.

`data/nodes.csv` is the single source for a node's id, name and class. The
map in `figs/fig-plumbing.typ` draws exactly those nodes, and every step of
`= Routine activities` in `nhs-patient-records.typ` names them by id.

Four things must hold, and this script fails with the reason when one does not:

  1. every id a table uses exists in the CSV;
  2. every node in the CSV appears in at least one activity, so the set of
     activities covers the map (this is what "comprehensive" means here);
  3. the drawing and the CSV list the same nodes;
  4. the letter of each id is its class, so a colour in a table cannot
     disagree with the legend.

Run as `make check`, or `python3 tools/nodes.py -v` for the activity counts.
"""

from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NODES = ROOT / "data" / "nodes.csv"
MAIN = ROOT / "nhs-patient-records.typ"
FIGURE = ROOT / "figs" / "fig-plumbing.typ"

SECTION = "= Routine activities"
# Subsections that carry prose rather than steps. Anything else under the
# section heading is an activity and must have a table.
NO_STEPS: set[str] = set()

CLASS_LETTER = {
    "store": "S",
    "copy": "C",
    "index": "I",
    "transfer": "T",
    "portal": "P",
    "transaction": "X",
}


def nodes() -> dict[str, dict[str, str]]:
    with NODES.open(encoding="utf-8") as handle:
        return {
            row["Id"].strip(): {"name": row["Node"].strip(), "class": row["Class"].strip()}
            for row in csv.DictReader(handle)
        }


def activities(text: str) -> list[tuple[str, list[str]]]:
    """Every `== ` heading in the section, with the ids its tables use."""
    start = text.index(SECTION)
    rest = text[start:]
    end = rest.find("\n= ", 1)
    body = rest if end == -1 else rest[:end]
    out: list[tuple[str, list[str]]] = []
    for block in re.split(r"\n== ", body)[1:]:
        title = block.splitlines()[0].strip()
        # A step table names an id as a string; a plain actor is written as
        # words and carries no class.
        out.append((title, re.findall(r'"([SCITPX][0-9]+)"', block)))
    return out


def steps(text: str) -> dict[str, int]:
    """Table rows per activity, counted from the numbered row literals."""
    start = text.index(SECTION)
    rest = text[start:]
    end = rest.find("\n= ", 1)
    body = rest if end == -1 else rest[:end]
    counts: dict[str, int] = {}
    for block in re.split(r"\n== ", body)[1:]:
        title = block.splitlines()[0].strip()
        counts[title] = len(re.findall(r'\n  \("(\d+)",', block))
    return counts


def main_verbose(verbose: bool) -> int:
    known = nodes()
    text = MAIN.read_text(encoding="utf-8")
    problems: list[str] = []

    try:
        acts = activities(text)
    except ValueError:
        print(f"nodes: no `{SECTION}` section in nhs-patient-records.typ", file=sys.stderr)
        return 1

    if not acts:
        problems.append(f"no `== ` heading under `{SECTION}`")

    used: dict[str, int] = {id_: 0 for id_ in known}
    for title, ids in acts:
        if not ids and title not in NO_STEPS:
            problems.append(f"activity has no steps: {title}")
        for id_ in ids:
            if id_ not in known:
                problems.append(f"{id_} used in `{title}` is not in data/nodes.csv")
            else:
                used[id_] += 1

    # 2. every node appears somewhere, so the activities cover the map
    for id_, count in used.items():
        if count == 0:
            problems.append(f"{id_} ({known[id_]['name']}) appears in no activity")

    # 3. the drawing and the CSV agree
    figure = FIGURE.read_text(encoding="utf-8")
    drawn = set(re.findall(r'\bnode\("([^"]+)"\)', figure))
    for id_ in sorted(drawn - set(known)):
        problems.append(f"fig-plumbing draws {id_}, which is not in data/nodes.csv")
    for id_ in sorted(set(known) - drawn):
        problems.append(f"fig-plumbing does not draw {id_}")

    # 4. the letter is the class
    for id_, row in known.items():
        cls = row["class"]
        if cls not in CLASS_LETTER:
            problems.append(f"{id_} has class `{cls}`, which is not a node class")
        elif not id_.startswith(CLASS_LETTER[cls]):
            problems.append(f"{id_} starts with the wrong letter for `{cls}`")

    if problems:
        for problem in problems:
            print(f"nodes: {problem}", file=sys.stderr)
        return 1

    rows = steps(text)
    print(
        f"nodes ok: {len(known)} nodes, {len(acts)} activities, "
        f"{sum(rows.values())} steps"
    )
    if verbose:
        for title, ids in acts:
            print(
                f"  {title}: {rows.get(title, 0)} steps, "
                f"{len(ids)} node references, {', '.join(dict.fromkeys(ids))}"
            )
        for id_, count in used.items():
            print(f"  {id_} {known[id_]['name']}: {count}")
    return 0


if __name__ == "__main__":
    sys.exit(main_verbose("-v" in sys.argv[1:] or "--verbose" in sys.argv[1:]))
