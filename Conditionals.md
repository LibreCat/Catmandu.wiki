A **Conditional** is executed depending on a boolean condition that can be true or false. For instance, to skip a Catmandu item when the field _error_ exists one would write the conditional _exists_:

```
if exists(error)
  reject()
end
```

A condition contains an _if_ or _unless_ statement a **Conditional** (Fix functions which can be true or false), a _body_ of zero or more Fix functions and an optional _elsif_ or _else_ clause:

```
if exists(error)
   # Write here all the Fix functions when the field 'error' exists
end
```

```
unless exists(error)
  # Write here all the Fix functions when the field 'error' doesn't exist
end
```

```
if exists(error)
   # If error exists then do this
elsif exists(warning)
   # If warning exists then do this
else
   # otherwise do this
end
```

Catmandu also supports a limited number of boolean operators:

```
exist(foo)  and add_field(ok,1)     # only execute add_field() when 'foo' exists
exists(foo) or  add_field(error,1)  # only execute add_field() when 'foo' doesn't exist
```

Below follows some basic fix functions that are implemented in Catmandu. Check the manual pages of the individual Catmandu extensions for more elaborate Conditionals.

#### all_equal(_path_,_value_)

True, when the path exists and is exactly equal to a value. When the path points to a list, then all the list members need to be equal to the value. False otherwise.

```
if all_equal(year,"2018")
  set_field(published,"future")
end

if all_equal(animals.*,"cat")
  set_field(animal_types,"feline")
end
```

#### any_equal(_path_,_value_)
 
True, when the path exists and is exactly equal to a value. When the path points to a list, then at least one of the list members need to be equal to the value. False otherwise.

```
if any_equal(year,"2018")
  set_field(published,"future")
end

if any_equal(animals.*,"cat")
  set_field(animal_types,"some feline")
end
```

#### all_match(_path_,_regex_)

True, when the path exists and the value matched the _regex_ regular expression. When the path points to a list, then all the values have to match the regular expression. False otherwise.

```
if all_match(year,"^19.*$")
  set_field(period,"20th century")
end

if all_match(publishers.*,"Elsevier.*")
  set_field(is_elsevier,1)
end
```

#### any_match(_path_,_regex_)

True, when the path exists and the value matched the _regex_ regular expression. When the path points to a list, then at least one of the values has to match the regular expression. False otherwise.

```
if any_match(year,"^19.*$")
  set_field(period,"20th century")
end

if any_match(publishers.*,"Elsevier.*")
  set_field(some_elsevier,1)
end
```

#### exists(_path_)

True, when the path exists in the Catmandu item. False otherwise.

```
if exists(my.deep.field)
end

if exists(my.list.0)
end
```

#### greater_than(_path_,_number_)

True, when the path exists and the value is greater than a number. When the path points to a list, then all the members need to be greater than the number. False otherwise.

#### less_than(_path_,_number_)

True, when the path exists and the value is less than a number. When the path points to a list, then all the members need to be less than the number. False otherwise.


#### in(_path1_,_path2_)

True, when the values of the first path1 are contained in the values at the second path2. False otherwise.

For instance to check if two paths contain the same values type:

```
if in(my.title,your.title)
  set_field(same,1)
end
```

To check if a value in one path is contained in a list of an other path type:

```
if in(my.author,your.authors.*)
   set_field(known_author,1)
end
```

#### is_true(_path_)
True, if the value at path can be evaluated to a boolean true. False otherwise

#### is_false(_path_)
True, if the value at path can be evaluated to a boolean false. False otherwise