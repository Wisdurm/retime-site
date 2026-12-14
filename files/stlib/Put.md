# Put()

The `Put()` function prints its arguments as strings to standard output.
For more on how objects can be interpreted as strings and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Prints Hi
Put("Hi")

# Prints 1.0
Put(1)

# Prints 123
Put("1" "2" "3")

# Prints 2<F
Put(Object(50 60 70))

# Prints 2<F
Set(x Object(50 60 70))
Put(x)
```
