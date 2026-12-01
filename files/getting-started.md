# Basics

## Installation

To get started, you should have followed the instructions on [the installation
page](/installation.md) and should now have a working Re-time environment.

## Repl

### Hello world

## Language

### Statements

Unlike most other languages, Re-time does not have statements, and everything is
in fact just built out of function calls.

To understand functions, we must first take a look at objects.

## Objects


### Values

### Lists

## Functions

What seperates a function and object? Well the answer is actually quite simple:
nothing. Every object from earlier examples was actually also a function, and
every function we will see later is also an object. It is important to realize
that this isn't simply semantics, **there is no such thing as function in
Re-time**. If you go look at the source code of Re-time you will find this:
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
- or a built-in function (we will also get to this)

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

To start, let's look at a few simple functions

print when *called*

+ add when *called*

Notice the emphasis on *when called*.

series

But how are they not called immediately? Enter evaluation.

### Evaluation

#### Thunk


## Libraries
