Most of the Catmandu processing doesn't require you to write any code. With our command line tools you can store data files into databases, index your data, export data in various formats and provide basic data cleanup operations.

#### convert
For example, if you have a YAML file `test.yml` like:

```yaml
---
first: Charly
last: Parker
job: Artist
---
first: Albert
last: Einstein
job: Physicist
---
first: Bruce
last: Wayne
job: Superhero
...
```

and you are required to transform it into JSON. Using the `catmandu` command you can do this with these options:

```bash
$ catmandu convert YAML to JSON < test.yml
```

Basically you connect a YAML importer to a JSON exporter (see [[Concepts]] if you don't know what importers and exporters are).

Need some fancy export? Then use the Template exporter which uses a template file like 'test.xml.tt' below to render the output.

```xml
<foo>
 <first>[% first %]</first>
 <last>[% last %]</last>
 <job>[% job %]</job>
</foo>
```

To run the `catmandu` command you need to provide 'Template' as the exporter to write into and a full path to the template file (without the `.tt` extension):

```bash
$ catmandu convert YAML to Template --template `pwd`/test.xml < test.yml
```

Which produces the output:

```xml
<foo>
 <first>Charly</first>
 <last>Parker</last>
 <job>Artist</job>
</foo>
<foo>
 <first>Albert</first>
 <last>Einstein</last>
 <job>Physicist</job>
</foo>
<foo>
 <first>Bruce</first>
 <last>Wayne</last>
 <job>Superhero</job>
</foo>
```

#### import 

Using this command line tools indexing data becomes also very easy. Boot up a ElasticSearch and run the command below to index the `test.yml` file:

```bash
$ catmandu import YAML to ElasticSearch --index_name demo < test.yml
```

To show the results from your hard work we can export all the records from the ElasticSearch store:

```bash
$ catmandu export ElasticSearch --index_name demo to JSON
```
```json
{"first":"Albert","_id":"3A07B0F8-0973-11E2-98F8-F84380C42756","last":"Einstein","job":"Physicist"}
{"first":"Charly","_id":"3A0792D0-0973-11E2-8724-A22A2812F5B2","last":"Parker","job":"Artist"}
{"first":"Bruce","_id":"3A07B5EE-0973-11E2-97BF-E053E6A92BE5","last":"Wayne","job":"Superhero"}
```

We can even be more lazy by creating a catmandu.yml file containing the connection parameters to the ElasticSearch:

```yaml
---
store:
 Demo:
  package: ElasticSearch
  options:
    index_name: demo
```

Using the configuration file above indexation of YAML data can be done like this:

```bash
$ catmandu import YAML to Demo < ~/Desktop/test.yaml
```

#### export

And exporting all data can be done like this:

```bash
$ catmandu export Demo
```

For Catmandu stores that support a query language, exporting data can be very powerfull using the '--query' option. E.g. we can export all records about 'Einstein' from our ElasticSearch store using:

```bash
$ catmandu export Demo --query "Einstein"
```

#### cleanup

The previous examples were all pretty easy. In real life we, as librarians, have to deal with data formats such as: MARC, MAB, DublinCore, RDF and more. With Catmandu you can process all these formats with the same commands as shown above.

You were given a MARC file and were asked to extract all the titles from the file? With our command line tools that can be as easy as:

```bash
$ catmandu convert MARC --fix 'marc_map("245","title") remove_field(record")' < marc.mrc
```

This will produce a JSON output containing all the titles. The '--fix' option on the command line will execute these fixes:

```lua
marc_map("245","title") 
remove_field(record)
```

The [[Fix language]] is a tiny language we invented to manipulate data. Fixes should be easy to read or create even if you don't have any programming skills!

When you know how to extract data from a MARC file, it is very easy to import it into ElasticSearch:

```bash
$ catmandu import MARC --fix 'marc_map("245","title") remove_field(record")' to Demo < marc.mrc
```

Notice how we made use of the 'Demo' shortcut as explained above.