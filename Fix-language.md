Catmandu comes with a small domain specific language for manipulation of data
[[items]] called **Fix**. The **Fix** consists of

* *[[Paths]]* to refer to particular parts of an item
* *[[Functions]]* to manipulate (parts of) an item
* *[[Selectors]]* to manipulate which items end up in the end result
* *[[Conditionals]]* to control when to apply which Fix functions
* *[[Binds]]* to manipulate the execution of Fix functions
* *[[Comments]]* to provide documentation in the Fix script

The formal fix language grammar is defined in module [Catmandu::Fix](https://metacpan.org/pod/Catmandu::Fix).
The [[Fixes Cheat Sheet]] contains a condense summary of the functionality of fix language.
