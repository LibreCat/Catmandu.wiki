.SUFFIXES: .md .html
.PHONY: files publish

default: index.html

index.md: files ../*.md metadata.yml
	cat metadata.yml > $@
	perl combine-handbook.pl < ../Home.md >> $@

files:
	rsync -r --include="*.jpg" --include="*.png" --exclude="*" ../files/ files/

PANDOC_OPTIONS=--toc -N -s --section-divs --template template.html
PANDOC_OPTIONS+=--css https://maxcdn.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css
PANDOC_OPTIONS+=--css layout.css

.md.html:
	pandoc $(PANDOC_OPTIONS) -t html5 -o $@ $<

CATMANDU=../../Catmandu

homepage: index.html
	cp layout.css files
	git -C $(CATMANDU) pull origin gh-pages
	rsync -r files/ $(CATMANDU)/files/
	cp layout.css $(CATMANDU)
	cp index.html $(CATMANDU)

publish: homepage
	git -C $(CATMANDU) add --all .
	git -C $(CATMANDU) commit -m "update via Makefile" || true
	git -C $(CATMANDU) push origin gh-pages

clean:
	rm index.*
	rm -rf files/

