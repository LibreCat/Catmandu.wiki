Using a **Condition** Fix functions are executed depending on a boolean condition that is true or false. For instance, to skip a Catmandu item when the field _error_ exists one would write:

```
if exists(error)
  reject()
end
```

A condition contain an _if_ or _unless_ statement a **Conditional** (Fix functions which can be true or false), a _body_ of zero or more Fix functions and an optional _else_ clause:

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
else
   # otherwise do this
end
```

Here follows some basic fix functions that are implemented in Catmandu:

####all_equal(_path_,_value_)

True, when the path exists and is exactly equal to a value. When the path points to a list, then all the list members need to be equal to the value. False otherwise.

```
if all_equal(year,"2018")
  set_field(published,"future")
end

if all_equal(animals.*,"cat")
  set_field(animal_types,"feline")
end
```

####any_equal(_path_,_value_)

True, when the path exists and is exactly equal to a value. When the path points to a list, then at least one of the list members need to be equal to the value. False otherwise.

```
if any_equal(year,"2018")
  set_field(published,"future")
end

if any_equal(animals.*,"cat")
  set_field(animal_types,"some feline")
end
```

####all_match(_path_,_regex_)

True, when the path exists and the value matched the _regex_ regular expression. When the path points to a list, then all the values have to match the regular expression. False otherwise.

```
if all_match(year,"^19.*$")
  set_field(period,"20th century")
end

if all_match(publishers.*,"Elsevier.*")
  set_field(is_elsevier,1)
end
```

####any_match(_path_,_regex_)

True, when the path exists and the value matched the _regex_ regular expression. When the path points to a list, then at least one of the values has to match the regular expression. False otherwise.

```
if any_match(year,"^19.*$")
  set_field(period,"20th century")
end

if any_match(publishers.*,"Elsevier.*")
  set_field(some_elsevier,1)
end
```

####exists(_path_)

True, when the path exists in the Catmandu item. False otherwise.

```
if exists(my.deep.field)
end

if exists(my.list.0)
end
```