# Log()

The `Log()` function prints its arguments as numbers to standard output.
Arguments are evaluated.

For more on how objects are interpreted as strings by Log(), see "print
conversion" in [type conversion](/type-conversion.md).

## Try it
```
# Prints 1.0
Log(1)

# Prints 1.02.03.0
Log(1 2 3)

# Prints [1.0 2.0 3.0]
Log(Object(1 2 3))

# Prints 3.0
Set(x Object(1 2 3))
Log(x)
```
