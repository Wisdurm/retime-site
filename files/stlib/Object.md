# Object()

The `Object()` function adds all of its arguments into an object and returns it.
Arguments can be values or objects. Arguments are not evaluated.

## Try it
```
# Returns []
Object()

# Returns [1.0 2.0 3.0]
Object(1 2 3)

# Returns [1.0 THUNK|...|THUNK THUNK|...|THUNK]
Object(1 Put("MOI") +(5 10))

# Prints [THUNK|...|THUNK]
Object(Object(1 2 3))
```
