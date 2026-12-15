# +()

The `+()` function adds together all of its arguments' values.

For more on how objects can be interpreted as numbers and when they are
evaluated, see [type conversion](/type-conversion.md).

## Try it
```
# Returns 3
+(1 2)

# Returns 10
+(1 2 3 4)

# Returns 5 because of evaluation
+(2 Object(1 2 3))

# Returns 0
+()
```
