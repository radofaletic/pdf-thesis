
default: thesis

all: thesis-all

clean: clean-tex
	rm -rf *.ps thesis.pdf

clean-tex:
	rm -rf *~ *.out *.aux *.bbl *.blg *.dvi *.idx *.ilg *.ind *.log *.toc

thesis:
	pdflatex thesis

thesis-all: thesis
	bibtex thesis
	makeindex thesis
	pdflatex thesis
	pdflatex thesis
	pdflatex thesis

