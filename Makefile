SHELL := /bin/bash
MAIN := main

.PHONY: pdf clean distclean

pdf:
	@if command -v latexmk >/dev/null 2>&1; then \
		latexmk -pdf -interaction=nonstopmode -file-line-error $(MAIN).tex; \
	else \
		pdflatex -interaction=nonstopmode -file-line-error $(MAIN).tex && \
		bibtex $(MAIN) && \
		pdflatex -interaction=nonstopmode -file-line-error $(MAIN).tex && \
		pdflatex -interaction=nonstopmode -file-line-error $(MAIN).tex; \
	fi

clean:
	@rm -f *.aux *.bbl *.bcf *.blg *.fdb_latexmk *.fls *.lof *.log *.lot *.out *.run.xml *.synctex.gz *.toc *.xdv

distclean: clean
	@rm -f $(MAIN).pdf
