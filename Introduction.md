Catmandu provides a suite of Perl modules to ease the import, storage, retrieval, export and transformation of metadata records. Combine Catmandu modules with web application frameworks such as [PSGI/Plack](http://plackperl.org/) document stores such as [MongoDB](http://www.mongodb.org/) and full text indexes as [Solr](http://lucene.apache.org/solr/) to create a rapid development environment for digital library services such as institutional repositories and search engines.

###Where do we use it?

 In the [LibreCat](http://librecat.org) project it is our goal to provide in open source a set of programming components to build up digital libraries services suited to your local needs. Here is an example of the projects we are working on:

* **LibreCat-Catalog** :  a next generation institutional repository (in development).
* **LibreCat-Citation** : a [CSL](http://citationstyles.org/) based citation list (in development).
* **LibreCat-Search** : an [ElasticSearch](ttp://www.elasticsearch.org/) based front-end for institutional repositories. [GitHub](https://github.com/Universiteitsbibliotheek/MeerCat)
* **LibreCat-Grim** : a [Solr](http://lucene.apache.org/solr/)/(IIPImage)[http://iipimage.sourceforge.net/]  based image database.
* **LibreCat-Archive** : a [Fedora Commons](http://fedora-commons.org/) based digital repository.
* **LibreCat-Imaging** : a [MediaMosa](http://mediamosa.org/) based digitization workflow engine.

We have more than 60 Catmandu projects available at [GitHub LibreCat](https://github.com/organizations/LibreCat).

###Why do we use it?

<img src="http://librecat.org/assets/img/catmandu.png">

####Extract, Transform and Load

Create a search engine, one of your first tasks will to import data from various sources, map the fields to a common data model and post it to a full-text search engine. Perl modules such as [WebService::Solr](http://search.cpan.org/~bricas/WebService-Solr-0.17/lib/WebService/Solr.pm) or [ElasticSearch](http://search.cpan.org/~drtech/ElasticSearch-0.52/lib/ElasticSearch.pm) provide easy access to your favorite document stores, but you keep writing a lot of boilerplate code to create the connections, massaging the incoming data into the correct format, validating and uploading and indexing the data in the database. Next morning you are asked to provide a fast dump of records into an Excel worksheet. After some fixes are applied you are asked to upload it into your database. Again you hit Emacs or Vi and provide an ad-hoc script. In our LibreCat group we saw this workflow over and over. We tried to abstract this problem to a set of Perl tools which can work with library data such as MARC, Dublin Core, EndNote protocols such as OAI-PMH, SRU and repositories such as DSpace and Fedora. In data warehouses these processes are called ETL, _Extract_, _Transform_, _Load_. Many tools currenty exist for ETL processing but none adress typical library data models and services.

####Copy and Paste

As programmers, we would like to reuse our code and algorithms as easy as possible. In fast application development you typically want to copy and paste parts of existing code in a new project. In Catmandu we use a functional style of programming to keep our code tight and clean and suitable for copy and pasting. When working with library data models we use native Perl hashes and arrays to pass data around. In this way adhere to the rationale of Alan J. Perlis: "It is better to have 100 functions operate on one data structure than to have 10 functions operate on 10 data structures." Our functions are all based on a few primary data structures on which we define many functions (map, count, each, first, take, ...)

####Schemaless databases

 Working with native Perl hashes and arrays we would like to use an easy mechanism to store and index this data in a database of choice. In the past it was a nuisance to create database schemas and indexes to store and search your data. Certainly in institutional repositories this can be a ongoing job for a programmer because the metadata schemas are not fixed in time. Any new report will require you to add new data fields and new relations for which you need to change your database schema. With the introduction of schemaless databases the storage of complex records is really easy. Create a Perl hash excute the function 'add' and your record is stored into the database. Execute 'get' to load a Perl hash from the database in memory. With our _ElasticSearch_ plugin we even can provide you a CQL style query language for retrieval.


    my $obj = { name => { last => 'Bond' , full => 'James Bond' } , occupation => 'Secret Agent' };
    $store->bag->add($obj);
    
    $store->bag->search(cql_query => 'name.last = Bond')->each(sub {
        my $obj = shift;
        printf "%s\n" , $obj->{name}->{full};
    });

###Before you start

To get Catmandu running on your system you need to download and install the CPAN [Catmandu](http://search.cpan.org/search?query=Catmandu&mode=all) module.

As Catmandu has numerous dependencies, we recommend installing them fully automatically, which can be done as follows.

    $ sudo cpan
    o conf prerequisites_policy follow
    o conf build_requires_install_policy yes
    o conf commit
    install Task::Catmandu
    q

###Importer

Importers are Catmandu packages to read data into an application. We provide importers for MARC, JSON, YAML, CSV, Excel but also Atom and OAI-PMH endpoints.

As an example, lets create a Perl script to read a YAML file containing an array of values. We use the <tt>each</tt> function to loop through all the items

    #!/usr/bin/env perl
    use Catmandu::Importer::YAML;
    my $importer = Catmandu::Importer::YAML->new(file => "./test.yaml");

    my $count = $importer->each(sub {
        my $obj = shift;
        # .. your code ..
    });

    print "Read: $count YAML items\n";

Running this script using this [test.yaml](files/test.yaml) file you should see as output

    Read: 3 YAML items

Here is an example script to read 10 records from an OAI-PMH endpoint into an application:

    #!/usr/bin/env perl
    use Catmandu::Importer::OAI;

    my $importer = Catmandu::Importer::OAI->new(url => 'http://biblio.ugent.be/oai');

    my $count = $importer->take(10)->each(sub {
       my $obj = shift;
       # .. your code ..
    });

    print "Read sample of $count OAI items\n";

