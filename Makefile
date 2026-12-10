# Output is stamped with the build date: nhs_YYYY-MM-DD.pdf
DATE := $(shell date "+%Y-%m-%d")

PDF  := nhs_$(DATE).pdf
DEPS := main.typ theme.typ refs.yml $(wildcard data/*.csv) $(wildcard figs/*.typ)

$(PDF): $(DEPS)
	typst compile main.typ $@ --input date=$(DATE)

# Working note on extending the App. Separate from the research note's build.
app-extension.pdf: app-extension.typ theme.typ refs.yml $(wildcard data/*.csv)
	typst compile app-extension.typ $@ --input date=$(DATE)

app-extension: app-extension.pdf

# Markdown edition for machine reading, from the same source: the HTML export
# carries the body only, and a figure renders its data as a table. Committed,
# so a RAG pipeline needs no Typst.
md:
	typst compile --features html --format html --input date=$(DATE) --input target=html main.typ /tmp/nhs-note.html
	python3 tools/markdown.py /tmp/nhs-note.html nhs-patient-records.md --date $(DATE)

# Glossary rows must cover every term in the prose and agree with every
# expansion written there. Run before a release build.
check:
	python3 tools/glossary.py
	python3 tools/nodes.py

# Every top-level section must be in a stream's scope, and every label a
# stream names must exist. Run before a review, and after restructuring.
review-check:
	python3 tools/review_coverage.py

# Which stream reports are current, and the calls still needed for the rest.
# --only / --skip choose a subset, --adjudicate prints the synthesis call.
review-status:
	python3 tools/review_status.py

# Apply the adjudicator's patch list, one asserted anchor at a time.
# Dry run first: the anchor is verbatim, and a stale one is refused.
review-apply:
	python3 tools/apply_findings.py --dry-run
	python3 tools/apply_findings.py

# Check every quotation in the patch list against the page it came from.
review-quotes:
	python3 tools/verify_quotes.py

# The review is scratch: the note is the master. Delete it when applied.
review-clean:
	rm -rf review/report-*.md review/*-report*.md review/*-remaining*.md review/findings.yml review/streams

# Draft figures, one PDF each, for review before any is added to the note.
FIGS := $(filter-out figs/lib.typ figs/palette.typ figs/layout.typ, $(wildcard figs/*.typ))

figs: $(FIGS)
	@for f in $(FIGS); do \
	  typst compile $$f $${f%.typ}.pdf --root . || exit 1; \
	done
	@ls -1 figs/*.pdf

watch:
	typst watch main.typ nhs.pdf --input date=$(DATE)

preview: $(PDF)
	pdftoppm -png -r 110 $(PDF) /tmp/nhs-page

clean:
	rm -f nhs_*.pdf data.pdf

.PHONY: md check review-check review-status review-apply review-quotes review-clean figs watch preview clean app-extension
