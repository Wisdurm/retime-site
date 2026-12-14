# Not()

The `Not()` function inverts its first arguments bool value. For more on how
objects can be interpreted as bools and when they are evaluated, see [type
conversion](/type-conversion.md).

## Try it
```
# These all return 1.0
Not()
Not(nonexistent)
Not(Nil())
Not(Not(Not()))

# These all return []
Not(+())
Not(1)
Not(Not())
```
