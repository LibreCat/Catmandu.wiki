The command line client [`catmandu`](https://metacpan.org/pod/distribution/Catmandu/bin/catmandu) in installed with the main Catmandu package for easy data processing. The [[Command line client Cheat Sheet]] contains a comprehensive overview.

Calling `catmandu` without any arguments list the available commands:

```{.cmd}
$ catmandu
    Available commands:

      commands: list the application's commands
          help: display a command's help screen

        config: print the Catmandu config as JSON
       convert: convert objects
         count: count the number of objects in a store
          data: store, index, search, import, export or convert objects
        delete: delete objects from a store
        export: export objects from a store
        import: import objects into a store
          move: move objects to another store
```

The command `help` can be used to show more information about some command, for
instance by calling `catmandu help convert`. A brief help message is shown with
option `--help`, `-h` or `-?`, for instance `catmandu convert -?`.