# If()

The `If()` function interprets its first argument as a bool value. If it is
true, it evaluates its second argument and returns the result. If it is false,
it evaluates its third argument and returns the result. All arguments are
optional. In case a second argument is not provided and the condition is false,
an empty object is returned.

For more on how objects can be interpreted as bools and when they are evaluated,
see [type conversion](/type-conversion.md).

## Try it
```
# Prints True
If(1 Put("True") Put("False"))

# Also prints True
If(1 Put("True"))

# Prints False
If(Nil() Put("True") Put("False"))

# Returns 1
If(1 1 0)

# Returns []
If(Nil 1)

# Large bodies using Series()
If(<(0 Read(Input()))
	Series(
		Put("Congrats!")
		Put("You typed a large number!"))
	Series(
		Put("Fail!")
		Put("You typed a SMALL number!")))
```
