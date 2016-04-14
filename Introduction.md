**Catmandu** is a command line tool to access and convert data from your digital library, research services or any other open data sets. The toolkit was originally developed as part of the [[LibreCat]] project and attracts now an international development team with many participating institutions.

Catmandu has the following features, one can:

* download data via protocols such as OAI-PMH, SRU, SPARQL and Linked Data Fragments. 
* convert formats library format such as MARC, MODS, Dublin Core and but also others like JSON, YAML, XML, Excel and many more. 
* generate RDF and speak the Semantic Web. 
* index data into databases such as Solr, Elasticsearch and MongoDB. 
* use a simple [[Fix language]] to convert metadata into any format you like.

## Overview

### Where do we use it?

Catmandu is used in the [[LibreCat]] project for several applications.

We have more than 60 Catmandu projects available at [GitHub LibreCat](https://github.com/organizations/LibreCat).

### Why do we use it?

![](files/catmandu.png)

#### Extract, Transform and Load

Create a search engine, one of your first tasks will to import data from various sources, map the fields to a common data model and post it to a full-text search engine. Modules such as [WebService::Solr](http://search.cpan.org/~bricas/WebService-Solr-0.17/lib/WebService/Solr.pm) or [ElasticSearch](http://search.cpan.org/~drtech/ElasticSearch-0.52/lib/ElasticSearch.pm) provide easy access to your favorite document stores, but you keep writing a lot of boilerplate code to create the connections, massaging the incoming data into the correct format, validating and uploading and indexing the data in the database. Next morning you are asked to provide a fast dump of records into an Excel worksheet. After some fixes are applied you are asked to upload it into your database. Again you hit Emacs or Vi and provide an ad-hoc script. In our LibreCat group we saw this workflow over and over. We tried to abstract this problem to a set of tools which can work with library data such as MARC, Dublin Core, EndNote protocols such as OAI-PMH, SRU and repositories such as DSpace and Fedora. In data warehouses these processes are called ETL, _Extract_, _Transform_, _Load_. Many tools currenty exist for ETL processing but none adress typical library data models and services.

#### Copy and Paste

As programmers, we would like to reuse our code and algorithms as easy as possible. In fast application development you typically want to copy and paste parts of existing code in a new project. In Catmandu we use a functional style of programming to keep our code tight and clean and suitable for copy and pasting. When working with library data models we use native Perl hashes and arrays to pass data around. In this way adhere to the rationale of Alan J. Perlis: "It is better to have 100 functions operate on one data structure than to have 10 functions operate on 10 data structures." Our functions are all based on a few primary data structures on which we define many functions (map, count, each, first, take, ...)

#### Schemaless databases

In the past it was a nuisance to create database schemas and indexes to store and search your data. Certainly in institutional repositories this can be a ongoing job for a programmer because the metadata schemas are not fixed in time. Any new report will require you to add new data fields and new relations for which you need to change your database schema. With the introduction of schemaless databases the storage of complex records is really easy. With our _ElasticSearch_ Store we even can provide you a CQL style query language for retrieval.

### Before you start

See [[Installation]] for installation and [[Concepts]] for basic terms.


---

* If you like to learn more about these commands, then proceed to the chapter about the [[command line client]].
* If you need to cleanup your data, then proceed to the chapter about the [[Fixes]].
* If you are interested in writing web applications, then please proceed to the chapter about [[Dancer & Catmandu]].
* Or, follow our [advent calendar](http://librecatproject.wordpress.com)