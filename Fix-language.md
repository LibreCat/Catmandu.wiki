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

#### Paths

Almost any transformation on a Catmandu item contains a path to the part of the item that needs to be changed.
To upcase the _title_ field in an item the Fix _upcase_ need to be used:

```
upcase(title)
```

A field can be nested in **key-value-pairs** (objects). To access the field deep in a key-value-pair, the **dot-notation**
should be used:

```
upcase(my.deep.nested.title)
``` 

If a part of an item contains a **list** of fields than the **index-notation** should be used. Use index 0 to point to the first item in a list, index 1 to point to the second item in a list, index 3 to the third, etc, etc.

```
upcase(my.data.2.title)  # upcase the title of the 3rd item in the my.data list
``` 

For example, given this YAML input:
```yaml
___
title: My Little Pony
my:
 colors:
   - red
   - green
   - blue
 nested:
     a:
      b:
       c: Hoi!
```

The value 'My Little Pony' can be accessed using the path:

```
title
```

The value 'green' can be accessed using the path:

```
my.colors.1 
```

The value 'Hoi!' can be accessed using the path:

```
my.nested.a.b.c  
```

#####Wildcards
Wildcards are used to point to relative positions or many positions in a list. 

To point to the **first item** in a list (e.g. the value 'red' in the example above) the wildcard _$first_ can be used:

```
my.colors.$first 
```

To point to the **last item** in a list (e.g. the value 'blue' in the example above) the wildcard _$last_ can be used:

```
my.colors.$last 
```

In some cases, one needs to point to a position **before the first item** in a list. For instance, add a new field before the color 'red' in our example above, the wildcard '$prepend' should be used:

```
my.colors.$prepend
```

This wildcard can be used in the functions like **set_field**:

```
set_field(my.colors.$prepend,'pink')
```

To add a new field add the end of a list (after the color 'blue'), the wildcard '$append' should be used:

```
my.colors.$append
```

As in:

```
set_field(my.colors.$append,'yellow')
```

The **star notation** is used to point to **all** the items in a list:

```
my.colors.*
```

To upcase all the colors use:

```
upcase(my.colors.*)
```

When list are nested inside lists, then wildcards can also be nested:

```
my.*.colors.*
```

The above above can be used when the _my_ field contains a list which contains a _color_ field which contains again a list of data. E.g.

```yaml
---
my:
 - colors:
     - red
     - blue
 - colors:
     - yellow
     - green
```