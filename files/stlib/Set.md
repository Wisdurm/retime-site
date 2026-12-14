# Set()

The `Set()` function sets the value of argument 1 to the result of evaluated
argument 2, and returns the variable argument 1.

## Try it
```
# Returns x which is equal to 123
Set(x 123)

# Returns [1.0 2.0 3.0]
Set(x Object(1 2 3))

# Returns [THUNK|...|THUNK THUNK|...|THUNK]
Set(x Object(Put("Number:") Print(1)))
# Prints Number: 1
x()
```
