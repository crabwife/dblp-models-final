VENV_PYTHON := .venv/bin/python
PYTHON ?= $(if $(wildcard $(VENV_PYTHON)),$(VENV_PYTHON),python3)
.PHONY: main setup figures full clean
main:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error poster.tex
setup:
	@test -x $(VENV_PYTHON) || "$(PYTHON)" -m venv .venv
	$(VENV_PYTHON) -m pip install -r requirements.txt
figures:
	OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 OMP_NUM_THREADS=1 "$(PYTHON)" -c 'import json; exec("\n".join("".join(c["source"]) for c in json.load(open("run.ipynb"))["cells"]))'
full: figures
	latexmk -xelatex -jobname=poster-results -interaction=nonstopmode -halt-on-error poster.tex
clean:
	latexmk -xelatex -c poster.tex
