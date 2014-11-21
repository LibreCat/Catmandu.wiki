Catmandu **configuration options** can be stored in a file in the local directory. The file can be YAML, JSON or Perl format and is called `catmandu.yml`, `catmandu.json` or `catmandu.pl`. In this file you can set the default Catmandu stores and exporters to be used. Here is an example of a `catmandu.yml` file:

    ---
    exporter:
      JSON:
      package: JSON
      options:
        pretty: 1
    store:
      mo:
       package: MongoDB
       options:
        database_name: bibliographic
        default_bag: marc

For large configs it's more convenient to **split the config** into several files. You can do so by including the config hash key in the file name.

    catmandu.yaml
    catmandu.store.yaml
    catmandu.foo.bar.json

Config files are processed in alphabetical order. To keep things simple, values are not merged. The contents of `catmandu.store.yml` will overwrite configuration value `store` if it already exists.