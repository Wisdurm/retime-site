# Log()

The `Log()` function prints its arguments as numbers to standard output.
Arguments are evaluated.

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
