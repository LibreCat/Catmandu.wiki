* [[Fix language]]
* [[Fix packages]]
* [[Fixes Cheat Sheet]]

Fixes can be used for easy data manipulation by non programmers. Using a small [[Fix language]] also non-programmers can manipulate data objects. A plain text file of fixes can be created to specify all the data manipulations that need to be executed to 'massage' the data in the desired format.

As an example we will import data from a MARC file and change some metadata fields using Fix routines. Here is the code to run the example:

    use Catmandu::Fix;
    use Catmandu::Importer::MARC;
    use Data::Dumper;

    my $fixer = Catmandu::Fix->new(fixes => ['marc.fix']);
    my $it    = Catmandu::Importer::MARC->new(file => 'marc.txt', type => 'ALEPHSEQ');

    $fixer->fix($it)->each(sub {
        my $obj = shift;
        print Dumper($obj);
    });

The output of this script should generate something like this:

    $VAR1 = {
            '_id' => '000000043',
            'my' => {
                      'authors' => [
                                     'Patrick Hochstenbachhttp://ok',
                                     'Patrick Hochstenbach2My bMy eMy codeGhent1971',
                                     'Patrick Hochstenbach3',
                                     'Stichting Ons Erfdeel'
                                   ],
                      'language' => 'dut',
                      'subjects' => [
                                      'MyTopic1',
                                      'MyTopic2',
                                      'MyTopic3',
                                      'MyTopic4'
                                    ],
                      'stringy' => 'MyTopic1; MyGenre1; MyTopic2; MyGenre2; MyTopic3; MyTopic4; MyGenre4'
                    }
          };

We need two files as input: (marc.txt)[files/marc.txt] is a file containing MARC records and [marc.fix](files/marc.fix) contains the fixes that need to be applied to each MARC record. Lets take a look at the contents of this <tt>marc.fix</tt> file:

    marc_map('100','my.authors.$append');
    marc_map('710','my.authors.$append');
    marc_map('600x','my.subjects.$append');
    marc_map('008_/35-37','my.language');
    marc_map('600','my.stringy', -join => "; ");
    marc_map('199','my.condition', -value => 'ok');

    remove_field('record');

The fixes in this file are specialized in MARC processing. In line 1 we map the contents of the MARC-100 field into a deeply neested Perl hash with key 'authors'. In line 3 we map the contents of the MARC-600 x-subfield into the 'subjects' field. In Line 4 we read characters 35 to 37 from the MARC-008 control field into the 'language' key.

A Catmandu Fix provides also many functions to manipulate Perl hashes. The <tt>remove_field</tt>, as shown above in the fix file, will remove a key from a Perl hash. Other fix function are: add_field, capitalize, clone, collapse, copy_field, downcase, expand, join_field, move_fild, remove_field, replace_all, retain_field, set_field, split_field, substring, trim and upcase.


