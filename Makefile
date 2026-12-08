# Output is stamped with the build date: nhs_YYYY-MM-DD.pdf
DATE := $(shell date "+%Y-%m-%d")

PDF  := nhs_$(DATE).pdf
DEPS := main.typ theme.typ refs.yml $(wildcard data/*.csv)

$(PDF): $(DEPS)
	typst compile main.typ $@ --input date=$(DATE)

# Glossary rows must cover every term in the prose and agree with every
# expansion written there. Run before a release build.
check:
	python3 tools/glossary.py

watch:
	typst watch main.typ nhs.pdf --input date=$(DATE)

preview: $(PDF)
	pdftoppm -png -r 110 $(PDF) /tmp/nhs-page

clean:
	rm -f nhs_*.pdf data.pdf

.PHONY: check watch preview clean
