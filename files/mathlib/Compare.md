# =()

The `=()` function compares all of its arguments' identicality by value. If the
values are identical, the value is returned.

For more on how objects can be interpreted as numbers and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns []
=(2 5)

# Returns []
=(1 1 0)

# Returns 1
=(3 3)

# Returns 1
=(3 3 3)
```
