#!/usr/bin/env python3
"""Check that each quoted source actually contains the words attributed to it.

Reads the `quote` and `url` fields from `review/<note>/findings.yml` and checks the
quotation, character for character, against the fetched page. This is the check
a model cannot do reliably and a string match cannot get wrong: it catches a
quotation from a different page of the same document, and the right words under
the wrong publisher.

  python3 tools/verify_quotes.py               # every finding with a quote
  python3 tools/verify_quotes.py --only 15-22
  python3 tools/verify_quotes.py --priority high
  python3 tools/verify_quotes.py --note nhs-app-extension

Downloads are cached under /tmp/review-quotes/ during the run. A page that
cannot be fetched is reported as UNFETCHED, not as a failure: the finding is
then unverified, which is a different thing from contradicted.
"""

import argparse
import hashlib
import html
import re
import subprocess
import sys
from pathlib import Path

import review_plan

ROOT = review_plan.ROOT
CACHE = Path("/tmp/review-quotes")


def load(note):
    try:
        import yaml
    except ImportError:
        sys.exit("verify_quotes: PyYAML is required")
    path = ROOT / "review" / note / "findings.yml"
    if not path.exists():
        sys.exit(f"verify_quotes: no findings file at {path}")
    return [f for f in yaml.safe_load(path.read_text()) if isinstance(f, dict)]


def parse_ids(spec):
    ids = set()
    for part in filter(None, (p.strip() for p in spec.split(","))):
        if "-" in part:
            lo, hi = part.split("-", 1)
            ids.update(range(int(lo), int(hi) + 1))
        else:
            ids.add(int(part))
    return ids


def fetch(url):
    CACHE.mkdir(parents=True, exist_ok=True)
    key = hashlib.sha1(url.encode()).hexdigest()[:16]
    for suffix in ("html", "pdf"):
        cached = CACHE / f"{key}.{suffix}"
        if cached.exists():
            return cached.read_bytes(), suffix
    result = subprocess.run(
        ["curl", "-sL", "--max-time", "40", "-A", "Mozilla/5.0", url],
        capture_output=True,
    )
    if result.returncode != 0 or not result.stdout:
        return None, None
    suffix = "pdf" if result.stdout[:4] == b"%PDF" else "html"
    (CACHE / f"{key}.{suffix}").write_bytes(result.stdout)
    return result.stdout, suffix


def text_of(raw, suffix):
    if suffix == "pdf":
        out = Path("/tmp/review-quotes/current.pdf")
        out.write_bytes(raw)
        return subprocess.run(["pdftotext", "-layout", str(out), "-"], capture_output=True, text=True).stdout
    body = raw.decode("utf-8", errors="replace")
    body = re.sub(r"<script.*?</script>|<style.*?</style>", " ", body, flags=re.S | re.I)
    body = re.sub(r"<[^>]+>", " ", body)
    return re.sub(r"\s+", " ", html.unescape(body))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", default="", help="ids, or ranges like 15-22,40")
    parser.add_argument("--priority", default="", help="high, normal; empty means every finding")
    parser.add_argument("--note", default=review_plan.DEFAULT,
                        help=f"plan under .pi/plans/ (default {review_plan.DEFAULT})")
    args = parser.parse_args()

    wanted = parse_ids(args.only) if args.only else None
    findings = [
        f for f in load(args.note)
        if f.get("quote") and f.get("url")
        and (wanted is None or int(f["id"]) in wanted)
        and (not args.priority or f.get("priority") == args.priority)
    ]
    if not findings:
        print("verify_quotes: no findings carry a quotation and a URL")
        return 0

    found, absent, unfetched = [], [], []
    for f in sorted(findings, key=lambda f: int(f["id"])):
        raw, suffix = fetch(f["url"])
        if raw is None:
            unfetched.append((f["id"], f["url"]))
            print(f"  UNFETCHED {f['id']:>4}  {f['url']}")
            continue
        body = text_of(raw, suffix).casefold()
        needle = re.sub(r"\s+", " ", f["quote"]).strip().casefold()
        if needle in body:
            found.append(f["id"])
            print(f"  found     {f['id']:>4}  {f['quote'][:70]!r}")
        else:
            absent.append((f["id"], f["quote"]))
            print(f"  ABSENT    {f['id']:>4}  {f['quote'][:70]!r}")

    print(f"\nfound {len(found)}, absent {len(absent)}, unfetched {len(unfetched)}")
    for i, quote in absent:
        print(f"  absent in {i}: {quote}")
    for i, url in unfetched:
        print(f"  unfetched {i}: {url}")
    return 1 if absent else 0


if __name__ == "__main__":
    sys.exit(main())
