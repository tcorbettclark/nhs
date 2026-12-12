# Three documents, one build: the note in two forms and the App working note.
# Everything is written to out/. The PDFs carry the build date; the Markdown
# edition keeps one stable name, because a link to it should not go stale.
DATE := $(shell date "+%Y-%m-%d")
OUT  := out
NOTE ?= nhs-patient-records

PDF := $(OUT)/nhs-patient-records_$(DATE).pdf
MD  := $(OUT)/nhs.md
APP := $(OUT)/nhs-app-extension_$(DATE).pdf

DEPS := nhs-patient-records.typ theme.typ refs.yml $(wildcard data/*.csv) $(wildcard figs/*.typ)

all: $(PDF) $(MD) $(APP)

$(OUT):
	mkdir -p $(OUT)

$(PDF): $(DEPS) | $(OUT)
	typst compile nhs-patient-records.typ $@ --input date=$(DATE)

# The Markdown edition is built from the HTML export of the same source: the
# template exports the body only, and a figure renders its data as a table.
# Committed, because a retrieval pipeline should not need Typst. The script
# also writes out/sections/ and refreshes the section list in llms.txt.
$(MD): $(DEPS) tools/markdown.py | $(OUT)
	typst compile --features html --format html --input date=$(DATE) --input target=html nhs-patient-records.typ $(OUT)/.note.html
	python3 tools/markdown.py $(OUT)/.note.html $@ --date $(DATE)
	rm -f $(OUT)/.note.html

# Working note on extending the App. Separate source, same build and date.
$(APP): nhs-app-extension.typ theme.typ refs.yml $(wildcard data/*.csv) $(wildcard figs/*.typ) | $(OUT)
	typst compile nhs-app-extension.typ $@ --input date=$(DATE)

app-extension: $(APP)
md: $(MD)

# Glossary rows must cover every term in the prose and agree with every
# expansion written there. The App note prints the terms it uses, so its list
# must match the words in nhs-app-extension.typ. Run before a release build.
check:
	python3 tools/glossary.py
	python3 tools/nodes.py

# Every top-level section must be in a stream's scope, and every label a
# stream names must exist. Run before a review, and after restructuring.
review-check:
	python3 tools/review_coverage.py --note $(NOTE)

# Which stream reports are current, and the calls still needed for the rest.
# --only / --skip choose a subset, --adjudicate prints the synthesis call.
review-status:
	python3 tools/review_status.py --note $(NOTE)

# Apply the adjudicator's patch list, one asserted anchor at a time.
# Dry run first: the anchor is verbatim, and a stale one is refused.
review-apply:
	python3 tools/apply_findings.py --note $(NOTE) --dry-run
	python3 tools/apply_findings.py --note $(NOTE)

# Check every quotation in the patch list against the page it came from.
review-quotes:
	python3 tools/verify_quotes.py --note $(NOTE)

# The review is scratch: the note is the master. Delete it when applied.
review-clean:
	rm -rf review/$(NOTE)

# Draft figures, one PDF each, for review before any is added to the note.
FIGS := $(filter-out figs/lib.typ figs/palette.typ figs/layout.typ, $(wildcard figs/*.typ))

figs: $(FIGS)
	@for f in $(FIGS); do \
	  typst compile $$f $${f%.typ}.pdf --root . || exit 1; \
	done
	@ls -1 figs/*.pdf

watch:
	@mkdir -p $(OUT)
	typst watch nhs-patient-records.typ $(OUT)/nhs-patient-records.pdf --input date=$(DATE)

preview: $(PDF)
	pdftoppm -png -r 110 $(PDF) /tmp/nhs-page

# The Markdown edition is committed, so clean removes the PDFs and the
# temporary HTML but keeps whatever is tracked in out/.
clean:
	rm -f $(OUT)/*.pdf $(OUT)/.note.html nhs-*.pdf data.pdf

.PHONY: all md app-extension check review-check review-status review-apply review-quotes review-clean figs watch preview clean
