PDF  := data.pdf
SRC  := data.md
TPL  := template.typ
PANDOC_FLAGS := --pdf-engine=typst --template=$(TPL) --toc \
                --metadata title="Patient record data in the NHS"

$(PDF): $(SRC) $(TPL)
	pandoc $(SRC) -o $@ $(PANDOC_FLAGS)

html: $(SRC)
	pandoc $(SRC) -s --toc --metadata title="Patient record data in the NHS" -o data.html

preview: $(PDF)
	pdftoppm -png -r 110 $(PDF) /tmp/data-page

clean:
	rm -f $(PDF) data.html

.PHONY: html preview clean
