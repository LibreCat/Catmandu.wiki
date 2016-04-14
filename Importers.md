Importers are Catmandu packages to read data into an application. Catmandu provides importers for MARC, JSON, YAML, CSV, Excel, and many other input formats. One can also import from remote sources for instance via generic protocols such as SPARQL and OAI-PMH. 

The name of a Catmandu importer should be provided as first argument to the **convert** command.

Read JSON input:

```bash
$ catmandu convert JSON
```

Read YAML input

```bash
$ catmandu convert YAML
```

Read MARC input

```bash
$ catmandu convert MARC
```

Importer can accept options to be configured. For instance, the MARC importer can read in USMARC, MicroLIF, MARCMake, MARC-in-JSON, MARCXML and Aleph Sequential if the correct _type_ argument is provided

Read MARC-XML input

```bash
$ catmandu convert MARC --type XML < marc.xml
```

Read Aleph sequential input

```bash
$ catmandu convert MARC --type ALEPHEQ < marc.txt
```

Read more about the configuration options of importers by reading their manual pages:

```bash
$ catmandu help import JSON
$ catmandu help import YAML
```