# Output is stamped with the build date: nhs_YYYY-MM-DD.pdf
DATE := $(shell date "+%Y-%m-%d")

PDF  := nhs_$(DATE).pdf
DEPS := main.typ theme.typ refs.yml $(wildcard data/*.csv) $(wildcard figs/*.typ)

$(PDF): $(DEPS)
	typst compile main.typ $@ --input date=$(DATE)

# Glossary rows must cover every term in the prose and agree with every
# expansion written there. Run before a release build.
check:
	python3 tools/glossary.py

# Every top-level section must be in a stream's scope, and every label a
# stream names must exist. Run before a review, and after restructuring.
review-check:
	python3 tools/review_coverage.py

# Which stream reports are current, and the calls still needed for the rest.
# --only / --skip choose a subset, --adjudicate prints the synthesis call.
review-status:
	python3 tools/review_status.py

# Draft figures, one PDF each, for review before any is added to the note.
FIGS := $(filter-out figs/lib.typ, $(wildcard figs/*.typ))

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

.PHONY: check review-check review-status figs watch preview clean
