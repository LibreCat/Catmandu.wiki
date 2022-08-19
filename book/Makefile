.SUFFIXES: .md .html .pdf
.PHONY: git-clean files push

NAME=index

default: $(NAME).html

$(NAME).md: files ../*.md metadata.yml
	cat metadata.yml > $@
	perl combine-handbook.pl < ../Home.md >> $@

files:
	rsync -r --include="*.jpg" --include="*.png" --exclude="*" ../files/ files/

PANDOC_OPTIONS=--toc -N -s --section-divs --template template.html
PANDOC_OPTIONS+=--css https://maxcdn.bootstrapcdn.com/bootstrap/3.2.0/css/bootstrap.min.css
PANDOC_OPTIONS+=--css layout.css

.md.html:
	pandoc $(PANDOC_OPTIONS) -t html5 -o $@ $<

# requires LaTeX 
.md.pdf:
	pandoc $(PANDOC_OPTIONS) -o $@ $<

git-clean:
	#@if git status --porcelain 2>/dev/null | grep -q .; then echo "Nothing changed"; exit 1; fi 
	date

gh-pages: git-clean $(NAME).html
	cp layout.css files
	git checkout gh-pages
	git pull homepage gh-pages
	rsync -r files/ ../files/
	cp $(NAME).html ../index.html
	mv files/layout.css ..
	git add --all ../files
	git commit -m "update via Makefile"  || true
	git checkout master

push:
	git push homepage gh-pages
	git push origin master

init:
	git remote add homepage git@github.com:LibreCat/Catmandu.git
	git fetch homepage gh-pages
	git checkout --track homepage/gh-pages

clean:
	rm $(NAME).*
	rm -rf files/

