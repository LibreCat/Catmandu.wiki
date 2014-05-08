Welcome to the **[Catmandu documentation wiki](https://github.com/LibreCat/Catmandu/wiki)**!

Contributions are very welcome!

## Table of contents

* [[Introduction]]
    * [[Installation]]
    * [[Contribution]]
* [[Command line client]]
    * [[Configuration]]
    * [[Command line client Cheat Sheet]]
* [[Importers]]
* [[Exporters]]
* [[Stores]]
* [[Fixes]]
    * [[Fix language]]
    * [[Fix packages]]
    * [[Fixes Cheat Sheet]]
* [[Plugins]]
* [[Dancer & Catmandu]]
* [[Cheat sheets]]
  * [[Command line client Cheat Sheet]]
  * [[Fixes Cheat Sheet]]

## Hello World, Catmandu style

```bash
echo '{"hello":"world"}' | catmandu convert to YAML

cat records.mrc | catmandu convert MARC --fix 'marc_map("245","title")'
```

## Where to go from here?

* Install the software! [Here](https://github.com/LibreCat/Catmandu/wiki/Install) are some hints
* Or try or online [demo](http://demo.librecat.org/)
* Use the [cheat sheet](https://github.com/LibreCat/Catmandu/wiki/Cheat-Sheet) to try out some recipes
* And if you are a programmer, read the [dirty details](http://librecat.org/tutorial/) 

![the LibreCat logo](http://librecat.org/assets/img/librecat.png "LibreCat Logo")
