Hello, World Catmandu-style:

```perl
use Catmandu::Importer::MARC;

my $importer = Catmandu::Importer::MARC->new(file => "/foo/bar.marc", type=> "USMARC");
my $store = Catmandu::Store::MongoDB->new(database_name => 'test');

$store->bag->add_many($importer);
```
https://gist.github.com/4169957

*Introduction*

LibreCat is an open collaboration to provide freely available tools for library and research services.

Our aim is to:

 1. To create a high-level system of building blocks that can be reused when creating repository-like applications: Project Catmandu; 
 2. To create a next-generation repository services based on these building blocks: Project LibreCat.

LibreCat is an open collaboration. Starting with three universites (Lund, Gent and Bielefeld) we provide freely available tools for library and research services. We believe that LibreCat is a valuable set of applications and we would like to ensure its continued development for future innovations in the field of digital libraries and research services. 

 The applications should be perceived as supplementary tools to serve your unique local need without loosing interoperability and standardisation already achieved. 

 LibreCat invites academic institutions with own development expertise to reuse and contribute. If you want to take an active part in LibreCat, please feel free to contact us. 

 LibreCat software published at https://github.com/LibreCat is free software without warranty, liabilities or support; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 or any later version. Every contributor is free to state her/his copyright.

*Contributions*

We are grateful to the contributions of:

 * Lund University
   * Snorri Briem
   * Maria Hedberg
   * Dave Sheroham
   * Jörgen Eriksson
 * Ghent University
   * Nicolas Steenlant
   * Nicolas Franck
   * Patrick Hochstenbach
 * Bielefeld University
   * Vitali Peil
   * Petra Kohorst
   * Friedrich Summann
   * Najko Jahn
 * Wouter Willaert (Inuits) https://github.com/wouterw
 * Johann Rolschewski (ZDB Opac) https://github.com/jorol

Want to contribute? Feel free to add your name/institution/github account !

*Contact*

* patrick.hochstenbach (at) ugent.be
* najko.jahn (at) uni-bielefeld.de
* jorgen.eriksson (at) ub.lu.se

*Technology*

 * Perl
 * Solr
 * ElasticSearch
 * MongoDB
 * Plack/Dancer