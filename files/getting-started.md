# Basics

## Installation

To get started, you should have followed the instructions on [the installation
page](/installation.md) and should now have a working Re-time environment.

## Repl

When running Re-time without any arguments, you should be taken to the repl
(Read-eval-print-loop) which, as it sounds, is an environment where everything
you write is immediately evaluated and the result printed.

### Hello world

Let's do play around with some basics.

If you write the number 2 (and hit enter), you should see the following:
```
>> 2
2.0
```

The first line -- the >> 2 -- is the expression to be evaluated. Following this
we have the result of the evaluated expression, in this case 2.0. Let's try
something different:
```
>> Print(2)
2.0
[]
```

In this instance, you can see we called the Print() function, and as you would
expect, it printed the number 2.0. However, after the number we see `[]`, which
is the result of the expression. Every expression in Re-time must have a return
value, so in this case while the point of the Print() function is to print
something to the standard output, it still must have some value, in this case
`[]`, which means an empty object.

The print function is only good for numbers however. If you want to print some
words, use Put():
```
>> Put("Hello world!")
Hello world!
[]
```

To exit the repl, you can use the Exit() function (or simply C-c C-c or C-d).

## Language

Now that we've familiarized ourselves with the environment we're working in,
let's take a look at the language itself.

### Statements

Unlike most other languages, Re-time does not have **statements**, and is instead
built out of a large hierarchy of **expressions**. An expression in the case of
Re-time is always an function call. For example the following program is simply
a nested function call.
```
Series(
	Set(x 2)
	Put("My favorite number is: ")
	Print(x)
	Exit(0))
```

You don't need to understand everything yet, but look at how everything that
would usually be a statement in another language like variable declaration is
simply a function call inside the root Series() function.

Now we must obviously look at functions in order to start to grasp what we're
working with, however to understand functions, we must first take a look at
objects.

## Objects

An object is a list of symbols. That's it. For a purely-list/object-oriented
language you may have expected them to be more involved, but as of writing this
that's all there is.

The world symbol might still leave some ambiguity, but thankfully that's even
simpler. A symbol just means "either an object or value". We already went over
what an object is (a list of symbols), so let's take a look at what values are.

### Values

Values are numbers. This might also be anti-climactic! But that's all there is.
To be specific, values are double precision floating point numbers, or in
practice, decimal numbers. The 2.0 you saw in the beginning of this tutorial was
a double, that is a decimal number, that is a value. Re-time does not
discriminate between signed or unsigned or integer or real numbers, there is
only really a single type in Re-time: number.

### Lists

Lists -- or objects -- are recursive lists of symbols. That's about as complex
as it gets.

Objects are represented visually using square-bracket syntax. For example a list
containing the values 1, 2 and 3 would be represented as follows `[1.0 2.0
3.0]`. Re-time does not feature strings, and they are instead just lists again.
The values in the strings are unicode codepoint values. You can see this if you
type a string literal in the repl.
```
>> "Hello"
[72.0 101.0 108.0 108.0 111.0]
```

Now that you understand these basics, you already have a decent understanding of
Re-time. To complete that understanding, however, we now have to look at the
bread and butter of Re-time: functions.

## Functions

Did you notice the correspondence between "every program is a recursive function
call" and "every object is just a recursive list of symbols"? Well that is actually
key to understanding functions and Re-time as a whole.

What seperates a function and object? Well the answer is actually quite simple:
nothing. Every object from earlier examples was actually also a function, and
every function we will see later is also an object. It is important to realize
that this isn't simply semantics, **there is no such thing as function in
Re-time\***. If you go look at the source code of Re-time you will find this:
```haskell
data Object = Object [Symbol]
            | Thunk Ast.Ast
            | BuiltIn ([Symbol] -> (IORef Symtab) -> IO Symbol)
```
This is the internal representation of an object in Re-time. Incase you aren't
versed in Haskell, what this code means is that an object can internally be one
of the following:
- A list of symbols (objects or values)
- A thunk (we will get to this)
- or a built-in function. This is the asterisk (we will also get to this)

So internally, an object is quite complex, and this will obviously leak it's way
to the user experience, but in theory the language is still supposed to act like
objects are just one thing: a list of symbols.

But how do these come together to make the language work? How does anything
happen in Re-time if everything is just a recursive lists of numbers? Well to
begin, let's look at built-ins.

### Built-ins

Built-ins are the fundamental building blocks of Re-time. Since everything is a
just an object -- a recursive list of numbers -- there has to be something doing
all the work under the hood. This is the role of built-in functions.

To start, let's look at a simple function.

#### Print()

Print() is a function that will, as the name suggests, print its arguments.
```
>> Print(123)
123.0
[]
```
Print() is a built-in function, meaning that it is implemented in Haskell rather
than in Re-time itself. When Print() is **called**, it will output its arguments
(as numbers) to the standard output.

But what does "called" mean? A simple example is in the interpreter. If you type
a single function call in the interpreter, it will immediately be called. This
can be seen in the previous Print() example.

#### Series()

What about multiple function calls? Well this can be done with the Series()
function.

```
>> Series(Print(1) Print(2) Print(3))
1.0
2.0
3.0
[]
```

Series() will call, or **evaluate** all of it's arguments in series, and then
return the result of the last one. You could say it can be used to **compose**
larger functions from smaller ones.

To understand Re-time, we will have to look at one more function.

#### Object()

Object() will add all of it's members to a list, and then return it. Quite
simple.
```
>> Object(1 2 3)
[1.0 2.0 3.0]
```

If you remember the definition of objects, you might be thinking something. What
if we add Prints() to Object()?
```
>> Object(Print(1) Print(2) Print(3))
```
What will the result be? Can you guess based on what you've learned so far? No,
because there's something important to know.
```
>> Object(Print(1) Print(2) Print(3))
[THUNK|...|]
```
What are we looking at? Thunks, plain and simple. But what is a thunk? Why does
it exist? And is there someway we can call the returned object in the same way
we could call Series()? Yes. Enter evaluation.

### Evaluation

Evaluation is the Re-time specific term for "calling". The two mean the same
thing.
|| Blockquiote: Fun fact: In Runtime calling and evaluation were two different
	things! This led to a lot of problems and is the primary difference between
	Runtime and Re-time and is the key to how Re-time became usable.

#### Thunk

# Object creation (default initialize)


## Libraries
