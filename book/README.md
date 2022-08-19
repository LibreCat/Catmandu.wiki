1. Clone the Catmandu wiki repository as described at <https://github.com/LibreCat/librecat.github.io#readme> or:

       git clone git@github.com:LibreCat/Catmandu.wiki.git 
       cd Catmandu.wiki

2. Create the `gh-pages` branch tracking `gh-pages` at Catmandu repository:

       make init

3. Install pandoc and related software packages

4. Create and check `catmandu-book.html`

       cd book
       git pull
       make

5. Update and push to `gh-pages` branch

       make gh-pages
       git push homepage gh-pages # or: make push

