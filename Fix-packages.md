For an extended introduction into creating Fix packages read the two blog posts at:

* [[ Create a fixer - Part 1 | http://librecat.org/catmandu/2014/03/14/create-a-fixer.html]]
* [[ Create a fixer - Part 2 | http://librecat.org/catmandu/2014/03/26/creating-a-fixer-2.html]]

#### Create a Fix (short version)

The easiest way to create a new 'Fix' is by creating a Perl package in the Catmandu::Fix namespace that has a 'fix' instance method. For example:

    package Catmandu::Fix::foo;

    use Moo;

    sub fix {
        my ($self,$data) = @_;

        # Fix your data here...

        $data;
    }
    
    1;

When this code is installed in your PERL5LIB path as <tt>Catmandu/Fix/foo.pm</tt> then you fix scripts can execute this fix by running:

    foo()

Or, from the command line:

    $ catmandu convert JSON --fix "foo()" < data.json


