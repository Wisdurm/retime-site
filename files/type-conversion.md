# Type conversion

As went over in the [tutorial](/getting-started.md), Re-time does not have
types. Everything is recursive lists of numbers. However, to facilitate writing
useful programs, objects can be **interpreted** as different types.

A running theme with conversion is that objects are only evaluated as much as
they need to be. Conversion is picky. For example an object may have 15 thunk
members, but if only its last member is needed, then only its last member is
evaluated. This is different from normal evaluation, which would always evaluate
all members.

### Bool conversion

Bool conversion is the most simple, and only has two rules. However, it is also
the only one which **always** evaluates.

- If the symbol is an empty object, return false.
- Otherwise, return true.

### Number conversion

Number conversion is a bit more complex, but still intuitive, since numbers are
an actual type in Re-time.

If a function needs a number (for arithmetic for example), this is the process
by which it will obtain one from an symbol:
- If the symbol is a value, return it.
- It the symbol is an object:
  - If empty object, return 0.
  - If list of symbols, recursively return number from the last member.
  - If built-in, what are you doing?
  - If thunk, evaluate it and the return the number from the result.


### String conversion

String conversion is strange.

- If the symbol is a value, return it as a string (1 -> "1.0").
- If the symbol is an object:
  - If empty object, return empty string.
  - If list of symbols, convert every member to a number, convert every number
    to a character by unicode codepoint and then return that as a string.
  - If built-in, what are you doing?
  - If thunk, evaluate it and the return the string from the result.

### Print conversion

The Print() and Log() functions can also turn any object into a string, but they
have their own method for doing so. This is designed to allow representing
**any** object, and in a clearly understandable way.

- If the symbol is a value, return it as a string (1 -> "1.0").
- If the symbol is an object:
  - If list of symbols, return "[]" with every member inside, also turned into a
    string.
  - If built-in, return "Builtin".
  - If thunk, return "THUNK|...|THUNK" with the ... containing the ast tree as a string.
