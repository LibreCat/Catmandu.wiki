.SUFFIXES: .md .html .pdf

default: handbook.html

images:
	rsync -r --include="*.jpg" --include="*.png" ../files/ files/

handbook.md: ../*.md metadata.yml
	cat metadata.yml > $@
	perl combine-handbook.pl < ../Home.md >> $@

PANDOC_OPTIONS=--toc -N -s -S --section-divs --css layout.css

.md.html:
	pandoc $(PANDOC_OPTIONS) -t html5 -o $@ $<

