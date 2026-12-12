"""Load a review plan from `.pi/plans/<note>.yml`.

A plan says which note is under review, which files make a report stale, and
which stream owns which sections and artefacts. The tools take a note name and
read the plan; the agents hold the method and receive their sections at launch,
so neither a rename nor a second note edits fourteen prompts.

A stream is a dictionary under `streams:`:

  prose:
    whole: true                 # the whole note, not a set of sections
  systems:
    sections: [sec-systems, sec-epr-table]
    agent: review-systems       # optional; default review-<stream>
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PLANS = ROOT / ".pi" / "review"
DEFAULT = "nhs-patient-records"


def load(note=None):
    note = note or DEFAULT
    path = PLANS / f"{note}.yml"
    if not path.exists():
        sys.exit(f"review plan: no plan at {path}")
    try:
        import yaml
    except ImportError:
        sys.exit("review plan: PyYAML is required")
    plan = yaml.safe_load(path.read_text()) or {}
    plan.setdefault("note", note)
    plan.setdefault("title", note)
    plan.setdefault("source", f"{note}.typ")
    plan.setdefault("files", [])
    plan.setdefault("globs", [])
    plan.setdefault("streams", {})
    plan["path"] = path
    return plan


def names(plan):
    return list(plan["streams"])


def agent(plan, name):
    return plan["streams"][name].get("agent", f"review-{name}")


def sections(plan, name):
    return plan["streams"][name].get("sections", [])


def whole(plan, name):
    return bool(plan["streams"][name].get("whole"))


def headings(source_text):
    """Top-level and second-level headings, with their sec- labels.

    A top-level heading may be indented, because the landscape map page puts
    its heading inside a page block. Both levels are returned; only the first
    level has to be claimed.
    """
    found = []
    for number, line in enumerate(source_text.splitlines(), start=1):
        match = None
        if line.lstrip().startswith("== "):
            match = ("sub", line.split("==", 1)[1])
        elif line.lstrip().startswith("= "):
            match = ("top", line.split("=", 1)[1])
        if match:
            level, text = match
            label = None
            found_label = re.search(r"<(sec-[a-z0-9-]+)>", text)
            if found_label:
                label = found_label.group(1)
            title = text.split("<")[0].strip()
            found.append({"level": level, "title": title, "label": label, "line": number})
    return found
