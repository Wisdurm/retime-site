# *()

The `*()` function multiplies together all of its arguments' values.

For more on how objects can be interpreted as numbers and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns 10
*(2 5)

# Returns *36
*(3 3 4)

# Returns 20 because of evaluation
*(10 Object(1 2))

# Returns 1
*()
```
