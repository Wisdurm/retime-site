# Print()

The `Print()` function prints its arguments as numbers to standard output.
Arguments are not evaluated.

For more on how objects are interpreted as strings by Print(), see "print
conversion" in [type conversion](/type-conversion.md).

## Try it
```
# Prints 1.0
Print(1)

# Prints 1.02.03.0
Print(1 2 3)

# Prints a thunk
Print(Object(1 2 3))

# Prints [1.0 2.0 3.0]
Set(x Object(1 2 3))
Print(x)
```
