1. Clone the Catmandu wiki repository

       git clone git@github.com:LibreCat/Catmandu.wiki.git 
       cd Catmandu.wiki

2. Create the `gh-pages` branch tracking `gh-pages` at Catmandu repository:

       git remote add homepage git@github.com:LibreCat/Catmandu.git
       git fetch homepage gh-pages
       git checkout --track homepage/gh-pages

3. Install pandoc and related software packages

4. Create and check `catmandu-book.html`

       cd book
       git pull
       make

5. Update and push to `gh-pages` branch

       make gh-pages
       git push homepage gh-pages # or: make push

