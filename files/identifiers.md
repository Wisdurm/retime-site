# Identifiers

An identifier is the name which refers to a symbol, for example `Print` is an
identifier and so is `x`.

Identifiers in Re-time are incredibly liberal. The definition for a literal is
>> A series of characters surrounded by spaces, numbers or any of the other
	reserved characters `()"#`

That means these are all valid names for variables:
- x
- X
- Print
- Hello!
- !&@[]?=¤=?
- :]

And these are not valid names:
- 1x
- x1
- Pretty()Cool()Variable
- String"Lits!
- What a cool Variable

Here is a example of some pretty hard to read Re-time code:
```
Series(!??!??!?!??!!!/!/!!/!//!@£@£@£@[][][£$]$@£]}‰]\£@$
Set([][][][][]123)Copy(!$$$!
Print([][][][][]))
!$$$!1!$$$!2!$$$!3!$$$!4!$$$!5!$$$!6!$$$!7!$$$!8
Set(=> Object(Put("Fun!")))=>1=> =>)
```
This will simply print some numbers followed by "Fun! Fun! Fun!".

It is equivalent to:
```
Series(
	Set(numbers 123)
	Copy(PrintNumbers Print(numbers))
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	PrintNumbers()
	Set(PrintFun Object(Put("Fun!")))
	PrintFun()
	PrintFun()
	PrintFun()
)
```
