.DEFAULT_GOAL := pdf

LATEXMK ?= latexmk

.PHONY: pdf watch clean cleanall help

pdf:
	$(LATEXMK) main.tex

watch:
	$(LATEXMK) -pvc -view=none main.tex

clean:
	$(LATEXMK) -c main.tex

cleanall:
	$(LATEXMK) -C main.tex

help:
	@echo "make          Build build/main.pdf"
	@echo "make watch    Rebuild on save; stop with Ctrl-C"
	@echo "make clean    Remove auxiliary files; keep the PDF"
	@echo "make cleanall Remove auxiliary files and the PDF"
