# <()

The `<()` function compares all of its arguments' by value. If the values are in
order, it will return the first argument.

For more on how objects can be interpreted as numbers and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns 2
<(2 5)

# Returns []
<(1 2 2)

# Returns a thunk
<(-(2) 0 5)

# Returns []
<(1 2 0)
```
