Most of the Catmandu processing doesn't require you to write any code. With our command line tools you can store data files into databases, index your data, export data in various formats and provide basic data cleanup operations.

#### convert
For example, to extract all titles from a MARC record one can write

```bash
$ catmandu convert MARC to CSV --fix 'marc_map(245a,title); retain(title)' < data.mrc
```

In the example above, we import MARC and export it again as CSV while extracting the 245a field from a record and deleting all the rest. With the **convert** command one can transform data from one format to another.

Transform JSON to YAML:

```bash
$ catmandu convert JSON to YAML < data.json
```

Transform YAML to JSON:

```bash
$ catmandu convert YAML to JSON < data.json
```

Convert Excel to CSV:

```bash
$ catmandu convert XLS to CSV < data.xls
```

A [[Fix language]] can be used to extract the fields from a input you are interested in:

Convert Excel to CSV and only keep the _titles_, _authors_, and _year_ columns:

```bash
$ catmandu convert XLS to CSV --fix 'retain(titles,authors,year)' < data.xls
```

In formats such as JSON or YAML the data can be deeply nested. All these fields can be accessed and converted.

```bash
$ catmandu convert JSON --fix 'upcase(my.nested.field.1)' < data.xls
```

In the example above a JSON input is converted by upcasing the field _my_ that contains a field _nested_ that contains a field _field_ that contains a list for which the second item (indicated by _1_) should be upcased.

The convert command can also be used to extract data from a database. For example to download the Dublin Core data from the UGent institutional repository type:

```bash
$ catmandu convert OAI --url http://biblio.ugent.be/oai
```

To get a CSV export of all identifiers in this OAI-PMH service type:

```bash
$ catmandu convert OAI --url http://biblio.ugent.be/oai to CSV --fix 'retain(_id)'
```

Or a YAML file with all titles:

```bash
catmandu convert OAI --url http://biblio.ugent.be/oai --set public to YAML --fix 'retain(title)'
```