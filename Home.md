![Catmandu](http://librecat.org/assets/img/librecat.png)
Hello, World Catmandu-style:

```bash
echo '{"hello":"world"}' | catmandu convert to YAML

cat records.mrc | catmandu convert MARC --fix 'marc_map("245","title")'
```

## Introduction
Catmandu provides a suite of Perl modules to ease the import, storage, retrieval, export and transformation of metadata records. Combine Catmandu modules with web application frameworks such as PSGI/Plack, document stores such as MongoDB and full text indexes such as ElasticSearch to create a rapid development environment for digital library services such as institutional repositories and search engines.

With Catmandu we want to make it easier to extract, transform and load library related data such as: MARC, MAB, OAI-PMH, Z39.50, SRU, RDF and much more. Using small transformation language called **Fix**, we want to ease the communication between domain specialists and programmers how data should be transformed.

Where to go form here:

* Install the software [here](https://github.com/LibreCat/Catmandu/wiki/Install) are some hints
* Or try or online [demo](http://demo.librecat.org/)
* Use the [Cheat Sheet](https://github.com/LibreCat/Catmandu/wiki/Cheat-Sheet) to try out some recipes
* And if you are a programmer, read the [dirty details](http://librecat.org/tutorial/) 