#!/usr/bin/env python3
"""Build the Markdown edition from the HTML export.

`nhs-patient-records.typ` renders to HTML with `--input target=html`; the template then sets
the body only, and each figure that is a drawing in the PDF renders its data as
a table instead. This script turns that HTML into one Markdown file: captions
become bold paragraphs so a table keeps its caption in Markdown, citation links
become plain numbers, and the front matter and reading note are added.

The result is committed, because a RAG pipeline should not need Typst. Rebuild
it with `make md` after any change to the note.
"""

from __future__ import annotations

import argparse
import html
import re
import subprocess
from pathlib import Path

READING_NOTE = """\
# How to use this edition

This is the Markdown edition of a cited research note. The PDF is the edition of
record; this file exists so that a machine can read it.

- This file is the complete note: About, twelve numbered sections and the
  reference list, in that order. Section 1 has nine subsections. If a copy
  stops before the References, it was truncated; fetch the rest rather than
  inferring the contents from About or the list below.
- Headings carry the same numbers as the PDF. A `###` subsection is the natural
  retrieval unit; keep its heading with the text.
- Citation numbers such as [12] refer to the reference list at the end, which
  gives the publisher, title and URL of each source. Attribute a claim to that
  source, not to this note.
- Tables carry the same data as the PDF's tables. The PDF's charts appear here
  as tables of their numbers. The system map appears as a table of its edges;
  each activity's ladder is omitted because the step table beneath it has the
  same rows.
- Every factual statement carries its citation, and a quotation keeps the
  source's wording and punctuation.
- Each numbered section is also published on its own under `sections/`, for a
  fetch that caps before the whole file arrives.
- Figures and counts are current at the date on the cover. A later edition may
  differ.
"""


def read_meta(page: str) -> tuple[str, str, str]:
    title = re.search(r"<title>(.*?)</title>", page, re.S)
    author = re.search(r'<meta name="authors" content="(.*?)">', page)
    return (
        html.unescape(title.group(1).strip()) if title else "",
        html.unescape(author.group(1).strip()) if author else "",
        "",
    )


def unwrap_figures(page: str) -> str:
    """A caption becomes a bold paragraph, so the table keeps it in Markdown."""

    def replace(match: re.Match[str]) -> str:
        inner = match.group(1)
        caption = re.search(r"<figcaption>(.*?)</figcaption>", inner, re.S)
        body = re.sub(r"<figcaption>.*?</figcaption>", "", inner, flags=re.S)
        head = ""
        if caption:
            head = "<p><strong>" + caption.group(1).strip() + "</strong></p>\n"
        return head + body

    return re.sub(r"<figure[^>]*>(.*?)</figure>", replace, page, flags=re.S)


def tidy(markdown: str) -> str:
    # A citation link becomes the number the reference list uses.
    markdown = re.sub(
        r'<a href="#loc-\d+"[^>]*>(\[\d+\])</a>',
        r"\1",
        markdown,
    )
    # An internal reference keeps its text: the Markdown has no anchors.
    markdown = re.sub(r"\[([^\]]+)\]\(#[^)]+\)", r"\1", markdown)
    # Leftovers of the export: empty divs, span wrappers and id attributes.
    markdown = re.sub(r"</?div[^>]*>\s*", "", markdown)
    markdown = re.sub(r"</?figure[^>]*>\s*", "", markdown)
    markdown = re.sub(r"</?span[^>]*>", "", markdown)
    markdown = re.sub(r"\{#[a-z0-9-]+\}", "", markdown)
    markdown = re.sub(r"\[\]\{[^}]*\}", "", markdown)
    # Whitespace: no trailing spaces, no run of blank lines.
    markdown = "\n".join(line.rstrip() for line in markdown.splitlines())
    markdown = re.sub(r"\n{3,}", "\n\n", markdown)
    return markdown.strip() + "\n"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("html", type=Path)
    parser.add_argument("markdown", type=Path)
    parser.add_argument("--date", default="")
    parser.add_argument(
        "--base-url",
        default="https://raw.githubusercontent.com/tcorbettclark/nhs/main",
    )
    args = parser.parse_args()

    page = args.html.read_text(encoding="utf-8")
    # Blocks export as divs, and a div inside a table cell stops pandoc from
    # writing a Markdown table, so the tags go before conversion.
    page = re.sub(r"</?div[^>]*>", "", page)
    title, author, _ = read_meta(page)
    converted = subprocess.run(
        ["pandoc", "-f", "html", "-t", "gfm", "--wrap=none"],
        input=unwrap_figures(page),
        capture_output=True,
        text=True,
        check=True,
    ).stdout

    front = [
        "---",
        f'title: "{title}"',
        f'author: "{author}"',
        f'date: "{args.date}"',
        'edition: "LLM agent edition (Markdown)"',
        'source: "https://github.com/tcorbettclark/nhs"',
        "---",
        "",
    ]
    body = tidy(converted)
    # The cover's About block is a block rather than a heading, so the export
    # drops its label. Give it a heading here.
    body = body.replace(
        "This document addresses the following questions:",
        "## About\n\nThis document addresses the following questions:",
        1,
    )
    # A contents list makes the note's extent visible in the first few thousand
    # tokens, so a truncated fetch cannot mistake section 1 for the whole file.
    # Each entry links its own file, so the links are seen before any cap hits.
    chunks = section_chunks(body)
    contents = ["## Contents", ""]
    contents += [
        f"- [{n} {h}]({args.base_url}/out/sections/{n:02d}-{slug(h)}.md)"
        for n, h, _ in chunks
    ]
    contents += ["", ""]
    body = "\n".join(contents) + body
    body = body.rstrip()
    args.markdown.write_text(
        "\n".join(front) + READING_NOTE + "\n" + body
        + "\n\n---\n\nEnd of the note.\n",
        encoding="utf-8",
    )

    sections_dir = args.markdown.parent / "sections"
    sections_dir.mkdir(exist_ok=True)
    for old in sections_dir.glob("*.md"):
        old.unlink()
    for number, heading, text in chunks:
        name = f"{number:02d}-{slug(heading)}.md"
        head = [
            "---",
            f'title: "{number} {heading}"',
            f"part: {number}",
            f"of: {len(chunks)}",
            f'date: "{args.date}"',
            'parent: "out/nhs.md"',
            'source: "https://github.com/tcorbettclark/nhs"',
            "---",
            "",
        ]
        lead = (
            f"Part {number} of {len(chunks)} of *{title}*. The complete note is "
            "`out/nhs.md`; its reference list is at the end, and the section, "
            "table and figure numbers in the text resolve there.\n"
        )
        (sections_dir / name).write_text(
            "\n".join(head) + f"# {number} {heading}\n\n" + lead + "\n" + text + "\n",
            encoding="utf-8",
        )
    index = ["# Sections", "", f"*{title}*, section by section.", ""]
    index += [
        f"- [{n} {h}]({args.base_url}/out/sections/{n:02d}-{slug(h)}.md)"
        for n, h, _ in chunks
    ]
    index += ["", f"- [The complete note]({args.base_url}/out/nhs.md)", ""]
    (sections_dir / "index.md").write_text("\n".join(index), encoding="utf-8")

    update_llms(args.base_url, chunks)
    print(f"{args.markdown}: {len(body.splitlines())} lines, {len(chunks)} sections")
    return 0


def section_chunks(body: str) -> list[tuple[int, str, str]]:
    out = []
    for chunk in re.split(r"^## ", body, flags=re.M)[1:]:
        heading, _, text = chunk.partition("\n")
        match = re.match(r"(\d+)\s+(.*)", heading.strip())
        if match:
            out.append((int(match.group(1)), match.group(2).strip(), text.strip()))
    return out


def slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def update_llms(base_url: str, chunks: list[tuple[int, str, str]]) -> None:
    path = Path(__file__).resolve().parent.parent / "llms.txt"
    if not path.exists():
        return
    text = path.read_text(encoding="utf-8")
    start, end = "<!-- sections:start -->", "<!-- sections:end -->"
    if start not in text or end not in text:
        return
    block = [start, "## Sections", ""]
    block += [
        f"- [{n} {h}]({base_url}/out/sections/{n:02d}-{slug(h)}.md)"
        for n, h, _ in chunks
    ]
    block += [end]
    text = re.sub(
        re.escape(start) + r".*?" + re.escape(end),
        "\n".join(block),
        text,
        flags=re.S,
    )
    path.write_text(text, encoding="utf-8")


if __name__ == "__main__":
    raise SystemExit(main())
