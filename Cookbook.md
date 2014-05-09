##### Install Catmandu OAI processing on your computer

Make sure you have <tt>cpanm</tt> (hint: <tt>$ cpan App::cpanminus</tt>) installed.
 
   $ cpanm Catmandu::OAI

##### Read Dublin Core records from an OAI repository from the command line

1. Goto: http://www.opendoar.org/
2. Find a repository of choice
3. Read the base URL of the repository from the 'OAI-PMH'
4. Execute in a terminal the <tt>catmandu import</tt> command with the URL found in the OAI-PPMH field

E.g.

    $ catmandu convert OAI --url https://biblio.ugent.be/oai

##### Read Dublin Core records from an OAI repository in your Perl code

    use Catmandu;

    Catmandu->importer(OAI,url => 'https://biblio.ugent.be/oai')->each(sub {
       my $record = shift;
       print "$record\n";
    });

##### Convert Dublin Core records from an OAI repository into YAML from the command line

    $ catmandu convert OAI --url https://biblio.ugent.be/oai to YAML

##### Convert Dublin Core records from an OAI repository into YAML in your Perl code

    use Catmandu;

    my $importer = Catmandu->importer(OAI,url => 'https://biblio.ugent.be/oai');
    my $exporter = Catmandu->exporter(YAML);

    $exporter->add_many($importer);
    $exporter->commit;

##### Extract all identifiers from an OAI repository from the command line
  
    $ catmandu convert OAI --url https://biblio.ugent.be/oai --fix 'retain_field("_id")'

or if you like an CSV file

    $ catmandu convert OAI --url https://biblio.ugent.be/oai to CSV --fix 'retain_field("_id")'

##### Extract all identifiers from an OAI repository into CSV in your Perl code

    use Catmandu;

    my $importer = Catmandu->importer(OAI,url => 'https://biblio.ugent.be/oai');
    my $fixer    = Catmandu->fixer('retain_field("_id")');
    my $exporter = Catmandu->exporter(CSV);

    $exporter->add_many(
         $fixer->fix($importer)
    );

    $exporter->commit;

##### Show the speed of importing records from the command line

Hint: use the <tt>-v</tt> option

    $ catmandu convert -v OAI --url https://biblio.ugent.be/oai to CSV --fix 'retain_field("_id")' > /dev/null

Here we send the output to the /dev/null to show the verbose messages.

##### Show the speed of importing records from your Perl program

    use Catmandu;

    my $importer = Catmandu->importer(OAI,url => 'https://biblio.ugent.be/oai');
    my $fixer    = Catmandu->fixer('retain_field("_id")');
    my $exporter = Catmandu->exporter(CSV);

    $exporter->add_many(
         $fixer->fix($importer->benchmark)
    );

    $exporter->commit;