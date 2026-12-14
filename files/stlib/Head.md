# Head()

The `Head()` function returns the first member of an object. Doesn't evaluate anything.

## Try it
```
# Returns x which is equal to 123
Copy(x 123)

# Returns a thunk
Copy(PutHello Put("Hello"))
# Prints Hello
PutHello()

# Returns [THUNK|...|THUNK THUNK|...|THUNK]
Copy(x Series(Put("Number:") Print(1)))
# Prints Number: 1
x()
```
