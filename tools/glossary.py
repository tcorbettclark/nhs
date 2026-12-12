#!/usr/bin/env python3
"""Check data/glossary.csv against the document.

Four tests:
  1. coverage   every initialism or name used in the prose or a data table
                has a glossary row;
  2. agreement  an expansion written in the prose or a table matches the
                glossary, its short form, or a declared alias;
  3. years      a year near a term in the prose does not contradict the
                glossary pedigree. Off by default; run with --years.
  4. app        the terms nhs-app-extension.typ prints are the terms it uses.

Exit status 1 on any failure.
"""

import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GLOSSARY = ROOT / "data" / "glossary.csv"
APP = ROOT / "nhs-app-extension.typ"
# The App note sets its glossary from an explicit list, because Typst cannot
# read the prose it is setting. This test keeps the list and the prose equal.
APP_TERMS_RE = re.compile(r"#let app-terms = \((.*?)\n\)", re.S)

# Left alone by AGENTS.md, plus things that are not glossary terms: the build
# date format, initials of people, markup, and the in-house build and vendor
# names that appear inside one row of epr.csv.
ALLOW = {
    "A&E", "API", "CSV", "GP", "ID", "IT", "LLM", "NHS", "PDF", "REST", "UK", "URL",
    "HTML", "CT", "US", "DD", "MM", "YYYY-MM-DD", "TBC", "TCC", "OFFICIAL",
    "RS", "MAXIMS", "IMS", "EGTON",
    "CHARTS", "PICS", "PPM", "UHS", "YAS", "ESO", "EPCR", "CGI", "GOSH",
}

TERM_RE = re.compile(r"(?<![\w-])(?:[A-Z]{2,6}[0-9]?|[A-Z][a-z]?[A-Z][A-Za-z-]*[A-Z0-9]|dm\+d|6B|111)(?![\w-])")
WINDOW = 140

# Terms that are themselves the name of an instrument, used in the prose as a
# reference ("... without being asked (reg 71ZA)") rather than defined.
NO_DEFINITION = {"reg 71ZA"}


def words(text):
    return re.findall(r"[a-z0-9+&/'-]+", text.lower())


def rows():
    with GLOSSARY.open() as f:
        return list(csv.DictReader(f))


def strip_markup(text):
    text = re.sub(r"<[^>]+>", "", text)          # citation and label keys
    text = re.sub(r"#\w+(\[[^\]]*\])?", "", text)
    return text


def sources():
    yield ROOT / "nhs-patient-records.typ", strip_markup((ROOT / "nhs-patient-records.typ").read_text())
    for path in sorted((ROOT / "data").glob("*.csv")):
        if path.name == "glossary.csv":
            continue
        yield path, path.read_text()


def coverage(gl):
    known = set()
    for r in gl:
        known.add(r["term"].lower())
        known.update(a.strip().lower() for a in r["aliases"].split(";") if a.strip())
    missing = []
    for path, text in sources():
        for m in TERM_RE.finditer(text):
            term = m.group(0)
            low = term.lower()
            if term in ALLOW or low in known:
                continue
            # SNOMED is the first word of SNOMED CT.
            if any(k.startswith(low + " ") for k in known):
                continue
            line = text[: m.start()].count("\n") + 1
            missing.append(f"{path.name}:{line}: {term}")
    return sorted(set(missing))


def agreement(gl):
    """Every "(TERM)" parenthetical must sit after the glossary expansion or an
    alias. Entries whose expansion is the term itself (Cegedim, 6B) are skipped."""
    problems = []
    for r in gl:
        forms = [r["expansion"]] + [a.strip() for a in r["aliases"].split(";") if a.strip()]
        if r["term"] in NO_DEFINITION:
            continue
        if all(f.lower() == r["term"].lower() for f in forms):
            continue
        for path, text in sources():
            for m in re.finditer(r"\(" + re.escape(r["term"]) + r"\)", text):
                before = " ".join(text[max(0, m.start() - WINDOW): m.start()].split())
                bw = words(before)
                if any(f.lower() in before.lower() for f in forms):
                    continue
                # The window may have clipped the name at either end:
                # "e-Referral Service (e-RS)" for "NHS e-Referral Service",
                # "Freedom of Information (FOI)" for "... Act 2000".
                tails = {" ".join(bw[-k:]) for k in range(1, min(6, len(bw)) + 1)}
                if any(t in " ".join(words(f)) for f in forms for t in tails):
                    continue
                line = text[: m.start()].count("\n") + 1
                problems.append(f"{path.name}:{line}: {r['term']} sits after {before[-45:]!r}")
    return sorted(set(problems))


def years(gl):
    notes = []
    body = " ".join(strip_markup((ROOT / "nhs-patient-records.typ").read_text()).split())
    for r in gl:
        pedigree_years = set(re.findall(r"\b(?:19|20)\d{2}\b", r["pedigree"]))
        if not pedigree_years:
            continue
        for m in re.finditer(rf"(?<![\w-]){re.escape(r['term'])}(?![\w-])", body):
            near = body[max(0, m.start() - 70): m.end() + 70]
            found = set(re.findall(r"\b(?:19|20)\d{2}\b", near))
            if found and not (found & pedigree_years):
                notes.append(f"{r['term']}: prose {sorted(found)}, pedigree {sorted(pedigree_years)}")
    return sorted(set(notes))


def app_list():
    """Terms the App note prints, from its `#let app-terms` tuple."""
    m = APP_TERMS_RE.search(APP.read_text())
    if m is None:
        return None
    return re.findall(r'"([^"]+)"', m.group(1))


def app_used():
    """Terms the App note's prose, tables and labels use, with the list itself
    removed so that a wrong entry cannot vouch for itself. A term counts if it
    or one of its aliases appears in the file, in any case."""
    text = APP.read_text()
    m = APP_TERMS_RE.search(text)
    if m is not None:
        text = text[: m.start()] + text[m.end():]
    text = strip_markup(re.sub(r"//[^\n]*", "", text))
    used = []
    for r in rows():
        forms = [r["term"]] + [a.strip() for a in r["aliases"].split(";") if a.strip()]
        for f in forms:
            if re.search(r"(?<![\w-])" + re.escape(f) + r"(?![\w-])", text, re.I):
                used.append(r["term"])
                break
    return used


def app(gl):
    listed = app_list()
    if listed is None:
        return ["nhs-app-extension.typ has no #let app-terms list"]
    known = {r["term"] for r in gl}
    problems = [f"app-terms: {t} has no row in data/glossary.csv"
                for t in listed if t not in known]
    used = app_used()
    problems += [f"app-terms: {t} is used in nhs-app-extension.typ but not listed"
                 for t in used if t not in listed]
    problems += [f"app-terms: {t} is listed but used nowhere in nhs-app-extension.typ"
                 for t in listed if t not in used]
    return problems


def main():
    gl = rows()
    bad_cover = coverage(gl)
    bad_agree = agreement(gl)
    bad_app = app(gl)
    notes = years(gl) if "--years" in sys.argv else []

    for label, items in (("missing from the glossary", bad_cover),
                         ("expansion disagrees with the glossary", bad_agree),
                         ("the App note's glossary disagrees with its prose", bad_app)):
        if items:
            print(f"{label}:")
            for item in items:
                print(f"  {item}")
    if notes:
        print("year differs between prose and pedigree (check by hand):")
        for note in notes:
            print(f"  {note}")
    if bad_cover or bad_agree or bad_app:
        return 1
    print(f"glossary ok: {len(gl)} terms, {len(app_list() or [])} in the App note")
    return 0


if __name__ == "__main__":
    sys.exit(main())
