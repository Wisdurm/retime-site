# Read()

The `Read()` function interprets its argument as a string and tries to convert
it to a number in stoi/stod fashion.

For more on how objects can be interpreted as strings and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns 123.0
Read("123")

# Returns 123.5
Read("123.5")

# Returns []
Read("hello")
```
