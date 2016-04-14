Fix function manipulate fields in every item of a Catmandu [[Importer | Importers]]. For instance, using the command below the _title_ field will be upcased for every item in the input list of JSON items.

```bash
$ catmandu convert JSON --fix 'upcase(title)' < data.json
```

Fix functions can have zero or more **arguments** separated by commas:

```
vacuum()              # Clean all empty fields in a record
upcase(title)         # Upcase the title value
append(title,"-123")  # Add -123 at the end of the title value 
```

The arguments to a Fix function can be a **Fix path** or a **literal string**. Literal string can be quoted with double or single quotes.

```
append(title,"-123")
append(title,'foo bar')
```

In case of single quotes all the characters between quotes will be interpreted verbatim. When using double quotes, the values in quotes can be interpreted by some Fix functions.

```
replace_all(title,"My (.*) Pony","Our $1 Fish")   # Replace 'My Little Pony' by 'Our Little Fish'
```

Some Fix functions accept zero or more **options** which need to be specified as a _name_ _:_ _value_:

```
sort_field(tags, reverse:1)               # Sort the tags field in reverse order
lookup("title","dict.csv", sep_char:'|',default:'NONE')  # Lookup a title in a CSV file
```

Unless specified otherwise (such as in [[Binds]]), Fix function are executed in the order given by the Fix script:

```
upcase(authors.*)
append(authors.*,"abc")
replace_all(authors.*,"a","AB")
```

In the example above all transformations on the field _authors_ will be executed in the order give. First all the authors in the item will be upcased. Next, the string "abc" will be appended to all authors in the item. And, at the end all "a"-s in all authors will be replaced by "AB".