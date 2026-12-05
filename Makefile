PDF  := data.pdf
DEPS := main.typ theme.typ refs.yml $(wildcard data/*.csv)

$(PDF): $(DEPS)
	typst compile main.typ $@

watch:
	typst watch main.typ $(PDF)

preview: $(PDF)
	pdftoppm -png -r 110 $(PDF) /tmp/data-page

clean:
	rm -f $(PDF)

.PHONY: watch preview clean
