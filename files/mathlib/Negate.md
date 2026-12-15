# -()

The `-()` function negates together all of its arguments' values. When called
with a single argument, it can also be called to simply negate a single value.

For more on how objects can be interpreted as numbers and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns -3
-(3)

# Returns 5
-(10 5)

# Returns -8
-(1 2 3 4)

# Returns 5 because of evaluation
-(8 Object(1 2 3))

# Returns 0
-()
```
