Fixes can be used for easy data manipulation by non programmers. Using a small [[Fix language]] non-programmers can manipulate data objects. A plain text file of fixes can be created to specify all the data manipulations that need to be executed to 'massage' the data in the desired format.

As an example we will import data from a MARC file and change some metadata fields using Fix functions. 

First, make sure that you have Catmandu::MARC installed on your system.

     $ cpanm Catmandu::MARC

We will use the Catmandu [[command line client]] to extract data from an example USMARC file you can download via this: [[link | files/camel.usmarc]] - <tt>camel.usmarc</tt>.

With the <tt>convert</tt> command you can read data from a MARC [[Importer | Importers]] and convert it into a new format. By default, convert will output JSON:

    $ catmandu convert MARC < camel.usmarc
    {"record":[["LDR",null,null,"_","00755cam  22002414a 4500"],["001",null,null...
    ...
    ["650"," ","0","a","Cross-platform software development."]],"_id":"fol05882032 "}

You can make this conversion explicit:
   
    $ catmandu convert MARC to JSON < camel.usmarc

To 'massage' this MARC data we first will create a Fix file which contains all the Fix commands we will 
use. Create a text file 'fixes.txt' on your system with this input:

    remove_field('record');

And execute the following command:

    $ catmandu convert MARC --fix fixes.txt < camel.usmarc
    {"_id":"fol05731351 "}
    {"_id":"fol05754809 "}
    {"_id":"fol05843555 "}
    {"_id":"fol05843579 "}

You get much less JSON output! We have removed the field 'record' (containing the MARC data) from the JSON record. This is what the 'remove_field' Fix does: remove one field in a JSON record. We will use this remove_field('record') to make our output a bit more terse and easier readable.

With the 'marc_map' Fix from the Catmandu::MARC package we can extract MARC (sub)fields from the record. Add these to the fixes.txt file:

    marc_map('245','title');
    remove_field('record');

When we run our previous catmandu command we get the following output:

    $ catmandu convert MARC --fix fixes.txt < camel.usmarc
    {"_id":"fol05731351 ","title":"ActivePerl with ASP and ADO /Tobias Martinsson."}
    {"_id":"fol05754809 ","title":"Programming the Perl DBI /Alligator Descartes and Tim Bunce."}
    {"_id":"fol05843555 ","title":"Perl :programmer's reference /Martin C. Brown."}

We know that in the 650-a field of MARC we can find subjects. Lets add them in the Fix file 'fixes.txt':

    marc_map('245','title');
    marc_map('650a','subject');
    remove_field('record');

And run the command again:

    $ catmandu convert MARC --fix fixes.txt < camel.usmarc
    {"subject":"Perl (Computer program language)","_id":"fol05731351 ","title":"ActivePerl with ASP and ADO /Tobias Martinsson."}
    {"subject":"Perl (Computer program language)Database management.","_id":"fol05754809 ","title":"Programming the Perl DBI /Alligator Descartes and Tim Bunce."}
    {"subject":"Perl (Computer program language)","_id":"fol05843555 ","title":"Perl :programmer's reference /Martin C. Brown."}

The MARC 008 field from position 7 to 10 contains publication years. We can also add these to the 'fixes.txt' file:

    marc_map('245','title');
    marc_map('650a','subject');
    marc_map('008/7-10,'year');
    remove_field('record');

And run the command:
  
    $ catmandu convert MARC --fix fixes.txt < camel.usmarc
    {"subject":"Perl (Computer program language)","_id":"fol05731351 ","title":"ActivePerl with ASP and ADO /Tobias Martinsson.","year":"2000"}
    {"subject":"Perl (Computer program language)Database management.","_id":"fol05754809 ","title":"Programming the Perl DBI /Alligator Descartes and Tim Bunce.","year":"2000"}
    {"subject":"Perl (Computer program language)","_id":"fol05843555 ","title":"Perl :programmer's reference /Martin C. Brown.","year":"1999"}
    
You don't need to write fixes into a file to use them. E.g. if we want to have some statistic on the publication year in the camel.usmarc file we can do something like:

    $ catmandu convert MARC --fix "marc_map('008/7-10','year'); retain_field('year')" to CSV < camel.usmarc
    year
    2000
    2000
    1999
    .
    .

With marc_map we extracted the year form the 008 field. With retain_field we deleted everything in the output except for the field 'year'. We used the CSV [[Exporter | Exporters]] to present the results in an easy format.

***

* If you want to learn more about Fixess, then procees to our chapter about the [[Fix language]].
* If you want an overview of all available Fixes, then browse our [[Fixes Cheat Sheet]].
* If you are a programmer and want to create your own Fixes, then go to our [[Fix packages]].
