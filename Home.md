Hello, World Catmandu-style:

```bash
echo '{"hello":"world"}' | catmandu convert to YAML

cat records.mrc | catmandu convert MARC --fix 'marc_map("245","title")'
```

## Introduction
Catmandu provides a suite of Perl modules to ease the import, storage, retrieval, export and transformation of metadata records. Combine Catmandu modules with web application frameworks such as PSGI/Plack, document stores such as MongoDB and full text indexes such as ElasticSearch to create a rapid development environment for digital library services such as institutional repositories and search engines.