**Items** can be imported in many forms and by many methods. The easiest source of data is a file. For instance the following JSON file contains one object with two fields:

```{.cmd}
$ cat data/object.json
{
  "author": "Goldman, Emma",
  "title": "Living My Life"
}
```

File may also contain multiple items. The default JSON importer expects one JSON object on each line:

```
{ "author": "Gabriel, Mary", "title": "Notorious Victoria" }
{ "author": "Goldman, Emma", "title": "Living My Life" }
```

See [[Importers]] and [[Exporters]] for details how to read and write items sequentially. Items can also be stored with random access -- see [[Stores]] for details and examples.
