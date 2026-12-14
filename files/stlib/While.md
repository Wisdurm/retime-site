# While()

The `While()` function interprets its first argument as a bool value. If it is
true, it evaluates its second argument. Afterwards, it will again interpret its
first argument, and this continues until it is false, or the program stalls.
This will always return [].

For more on how objects can be interpreted as bools and when they are evaluated,
see [type conversion](/type-conversion.md).

## Try it
```
# Returns []
While(Nil())

# Prints 64.0
Series(
	Set(x 2)
	Set(i 5)
	While(<(0 i)
		Object(
			Set(x *(x 2))
			Set(i -(i 1)))())
	Print(x)
)
```
