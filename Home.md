Hello, World Catmandu-style:

```bash
echo '{"hello":"world"}' | catmandu convert to YAML

cat records.mrc | catmandu convert MARC --fix 'marc_map("245","title")'
```

* [[Introduction]]

##Where to go from here?

* Install the software! [Here](https://github.com/LibreCat/Catmandu/wiki/Install) are some hints
* Or try or online [demo](http://demo.librecat.org/)
* Use the [cheat sheet](https://github.com/LibreCat/Catmandu/wiki/Cheat-Sheet) to try out some recipes
* And if you are a programmer, read the [dirty details](http://librecat.org/tutorial/) 