#### Install Catmandu OAI processing on your computer

Make sure you have `cpanm` (hint: `$ cpan App::cpanminus`) installed.
 
   $ cpanm Catmandu::OAI

#### Read Dublin Core records from an OAI repository from the command line

1. Goto: http://www.opendoar.org/
2. Find a repository of choice
3. Read the base URL of the repository from the 'OAI-PMH'
4. Execute in a terminal the `catmandu import` command with the URL found in the OAI-PPMH field

E.g.

    $ catmandu convert OAI --url https://biblio.ugent.be/oai

#### Read Dublin Core records from an OAI repository in your Perl code

    use Catmandu;

    Catmandu->importer('OAI',url => 'https://biblio.ugent.be/oai')->each(sub {
       my $record = shift;
       print "$record\n";
    });

#### Convert Dublin Core records from an OAI repository into YAML from the command line

    $ catmandu convert OAI --url https://biblio.ugent.be/oai to YAML

#### Convert Dublin Core records from an OAI repository into YAML in your Perl code

    use Catmandu;

    my $importer = Catmandu->importer('OAI',url => 'https://biblio.ugent.be/oai');
    my $exporter = Catmandu->exporter('YAML');

    $exporter->add_many($importer);
    $exporter->commit;

#### Extract all identifiers from an OAI repository from the command line

    $ catmandu convert OAI --url https://biblio.ugent.be/oai --fix 'retain_field("_id")'

or if you like an CSV file

    $ catmandu convert OAI --url https://biblio.ugent.be/oai to CSV --fix 'retain_field("_id")'

#### Extract all identifiers from an OAI repository into CSV in your Perl code

    use Catmandu;

    my $importer = Catmandu->importer('OAI',url => 'https://biblio.ugent.be/oai');
    my $fixer    = Catmandu->fixer('retain_field("_id")');
    my $exporter = Catmandu->exporter('CSV');

    $exporter->add_many(
         $fixer->fix($importer)
    );

    $exporter->commit;

#### Show the speed of importing records from the command line

Hint: use the `-v` option

    $ catmandu convert -v OAI --url https://biblio.ugent.be/oai to CSV --fix 'retain_field("_id")' > /dev/null

Here we send the output to the /dev/null to show the verbose messages.

#### Show the speed of importing records from your Perl program

    use Catmandu;

    my $importer = Catmandu->importer('OAI',url => 'https://biblio.ugent.be/oai');
    my $fixer    = Catmandu->fixer('retain_field("_id")');
    my $exporter = Catmandu->exporter('CSV');

    $exporter->add_many(
         $fixer->fix($importer->benchmark)
    );

    $exporter->commit;

#### See some debug messages

In Catmandu 0.91 you can use the '-d' option on the command line to show debug messages:

    $ echo "{}" | catmandu -d convert —fix "add_field(test,123)"

Or, if you want full controll in your own Perl scripts:

Make sure you have `Log::Log4perl` installed (hint: `$ cpan Log::Log4perl`).

In your main program do:

    use Log::Any::Adapter;
    use Log::Log4perl;
    
    Log::Any::Adapter->set('Log4perl');
    Log::Log4perl::init('./log4perl.conf');

    ...your code...

with log4perl.conf like:

    log4perl.rootLogger=DEBUG,STDOUT
    log4perl.appender.STDOUT=Log::Log4perl::Appender::Screen
    log4perl.appender.STDOUT.stderr=1
    log4perl.appender.STDOUT.utf8=1

    log4perl.appender.STDOUT.layout=PatternLayout
    log4perl.appender.STDOUT.layout.ConversionPattern=%d [%P] - %p %l time=%r : %m%n

You will see now Catmandu log messages (e.g. for Fixes). 

If you want to add logging functionality in your own Perl modules you have two options;

1) Your package is a Catmandu::Importer or Catmandu::Exporter. In this case 
you are lucky because you have a logger as part of your instance:

    $self->log->debug('blablabla');  # where $self is an Importer,Fix or Exporter instance

2) You need to create the logger yourself. 

    package Foo::Bar;

    use Moo;
    use Log::Any qw($log);

    our $log = Log::Any->get_logger(category => __PACKAGE__);

    sub bar {
        my $self = shift;
        $log->debug('tadaah');
    }

If you want to see the logging messages only of your package, then use a this type of line in your log4perl.conf:

    log4perl.logger.Foo::Bar=DEBUG,STDOUT

or if you want to see all the log messages for Foo packages:

    log4perl.logger.Foo=DEBUG,STDOUT 
