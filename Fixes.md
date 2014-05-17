* [[Fix language]]
* [[Fix packages]]
* [[Fixes Cheat Sheet]]

Fixes can be used for easy data manipulation by non programmers. Using a small [[Fix language]] non-programmers can manipulate data objects. A plain text file of fixes can be created to specify all the data manipulations that need to be executed to 'massage' the data in the desired format.

As an example we will import data from a MARC file and change some metadata fields using Fix routines. 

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
    $ catmandu convert MARC to YAML < camel.usmarc

To 'massage' this MARC data we first will create a Fix file which contains all the Fix commands we will 
use. Create a text file 'fixes.txt' on your system with this input:

    remove_field('record');

And execute the following command:

    $ catmandu convert MARC --fix fixes.txt < camel.usmarc
    {"_id":"fol05731351 "}
    {"_id":"fol05754809 "}
    {"_id":"fol05843555 "}
    {"_id":"fol05843579 "}

You will see you get much less JSON output. We have removed the file 'record' (containing the MARC data) from the JSON record. This is what the 'remove_field' Fix does: remove one field in a JSON record. We will use this remove_field('record') to make our output a bit more terse and easier readable.