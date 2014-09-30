Importers are Catmandu packages to read data into an application. We provide importers for MARC, JSON, YAML, CSV, Excel, and other input formats. One can also import from remote sources for instance via generic protocols Atom and OAI-PMH endpoints. We also provide importers for different sources as arXiv.org, eurpopmc.org, inspirehet.net or crossref.org. For writing data see [[Exporters]].

As an example, lets create a Perl script to read a YAML file containing an array of values. We use the `each` function to loop through all the items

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

