* [[Fix language]]
* [[Fix packages]]
* [[Fixes Cheat Sheet]]

Fixes can be used for easy data manipulation by non programmers. Using a small [[Fix language]] also non-programmers can manipulate data objects. A plain text file of fixes can be created to specify all the data manipulations that need to be executed to 'massage' the data in the desired format.

As an example we will import data from a MARC file and change some metadata fields using Fix routines. 

First, make sure that you have Catmandu::MARC installed on your system.

    $ cpanm Catmandu::MARC

We will use the Catmandu [[command line client]] to extract data from an example USMARC file you can downloadd via this: [[link | files/camel.usmarc]]