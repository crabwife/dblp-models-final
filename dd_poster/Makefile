PYTHON ?= python3
.PHONY: main figures full clean
main:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error poster.tex
figures:
	OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 OMP_NUM_THREADS=1 $(PYTHON) -c 'import json; exec("\n".join("".join(c["source"]) for c in json.load(open("run.ipynb"))["cells"]))'
full: figures
	latexmk -xelatex -jobname=poster-results -interaction=nonstopmode -halt-on-error poster.tex
clean:
	latexmk -xelatex -c poster.tex
