VENV_PYTHON := .venv/bin/python
PYTHON ?= $(if $(wildcard $(VENV_PYTHON)),$(VENV_PYTHON),python3)
.PHONY: main setup figures full clean refs
# refs runs BibTeX on posterrefs.aux, so latexmk should ignore old poster.aux rules.
main: refs
	latexmk -xelatex -bibtex- -interaction=nonstopmode -halt-on-error poster.tex
setup:
	@test -x $(VENV_PYTHON) || "$(PYTHON)" -m venv .venv
	$(VENV_PYTHON) -m pip install -r requirements.txt
figures:
	OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 OMP_NUM_THREADS=1 "$(PYTHON)" -c 'import json; exec("\n".join("".join(c["source"]) for c in json.load(open("run.ipynb"))["cells"]))'
full: figures refs
	latexmk -xelatex -bibtex- -jobname=poster-results -interaction=nonstopmode -halt-on-error poster.tex
clean:
	latexmk -xelatex -c poster.tex

# Keep the three references available to single-pass editor builds.
refs: posterrefs.tex
posterrefs.tex: poster.tex posterrefs.bst ../manuscript/references.bib
	@{ printf '%s\n' '\bibstyle{posterrefs}'; \
	   sed -n 's/.*\\postercite{\([^}]*\)}.*/\\citation{\1}/p' poster.tex; \
	   printf '%s\n' '\bibdata{../manuscript/references}'; } > posterrefs.aux
	bibtex posterrefs
	@test "$$(grep -c '^\\posterreference{' posterrefs.bbl)" -eq 3
	mv posterrefs.bbl $@
