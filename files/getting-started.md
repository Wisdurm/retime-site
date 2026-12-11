# Basics

This tutorial will assume a decent understanding of programming fundamentals.

## Installation

To get started, you should have followed the instructions on [the installation
page](/installation.md) and should now have a working Re-time environment.

## Repl

When running Re-time without any arguments, you should be taken to the repl
(read-eval-print-loop) which, as it sounds, is an environment where everything
you write is immediately evaluated and the result printed.

### Hello world

Let's play around with some basics.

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
Re-time is always a function call. For example the following program is simply
a nested function call.
```
Series(
	Set(x +(1 2))
	Put("My favorite number is: ")
	Print(x)
	Exit(0))
```

You don't need to understand anything yet, but look at how everything that would
usually be a statement in another language like variable declaration is simply a
function call inside the root Series() function.

Now we must obviously look at functions in order to start to grasp what we're
working with, however to understand functions, we must first take a look at
objects.

## Objects

An object is a list of symbols. That's it. For a purely-list/object-oriented
language you may have expected them to be more involved, but as of writing this
that's all there is.

The word symbol might still leave some ambiguity, but thankfully that's even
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
This is the internal representation of an object in Re-time. In case you aren't
versed in Haskell, what this code means is that an object can internally be one
of the following:
- a list of symbols (objects or values)
- a thunk (we will get to this)
- or a built-in function. This is the asterisk (we will also get to this).

So internally, an object is quite complex, and this will obviously often leak
its way to the user experience, but in theory the language is still supposed to
act like objects are just one thing: a list of symbols.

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

Series() will call, or **evaluate** all of its arguments in series, and then
return the result of the last one. You could say it can be used to **compose**
larger functions from smaller ones.

To understand Re-time, we will have to look at one more function.

#### Object()

Object() will add all of its members to a list, and then return it. Quite
simple.
```
>> Object(1 2 3)
[1.0 2.0 3.0]
```

If you remember the definition of objects, you might be thinking something. What
if we add Print()s to Object()?
```
>> Object(Print(1) Print(2) Print(3))
```
What will the result be? Can you guess based on what you've learned so far? No,
because there's something important to know.
```
>> Object(Print(1) Print(2) Print(3))
[THUNK|...|THUNK]
```
What are we looking at? A thunk, plain and simple. But what is a thunk? Why does
it exist? And is there some way we can call the returned object in the same way
we could call Series()? Yes. Enter evaluation.

### Evaluation

Evaluation is the Re-time specific term for "calling". The two mean the same
thing.
> Fun fact: In Runtime calling and evaluation were two different
	things! This led to a lot of problems and is the primary difference between
	Runtime and Re-time and is the key to how Re-time became usable.

I've already called many things the key to Re-time, but evaluation may genuinely
be the most important part.

When we called Series(), the **evaluation strategy** of the program was quite
simple. It evaluated Series(), and Series() evaluated all of its arguments.
When we called Object(), although Object() was called and it returned a list as
we wanted, it did **not** evaluate the Print() arguments. This is kind of like
**lazy evaluation**, with one important distinction. Print() has side effects.
It prints something. This leads to **questionable evaluation**, which is my own
term for how Re-time works.

There is also one important difference between lazy and questionable evaluation,
which was very apparent when we printed the result of Object(): thunks need not
necessarily be evaluated.

#### Thunk

So what is a thunk? In languages with lazy evaluation (or non-strictness or
whatever) when you type an expression like:
```
x = 1 + 2;
print(x);
```
The value of x (1 + 2) is not evaluated until the print function is called. This
means that if print is never called, we never have to evaluate 1 + 2, which can
be very useful if it was instead some very expensive calculation. The way this
is accomplished is via **thunks**.
> In a language like Haskell this would actually be more complex and the
	compiler would probably just remove x and everything alltogether if it isn't
	needed but let's stick to what's relevant here.

A thunk stores `1 + 2` as a piece of code rather than as the number 3. This
means that we can delay calculating it until later when we need it.

In Re-time when we write an expression like Object(Print(123)) -- assuming
Object() is evaluated -- the function Object() will be called with a thunk as an
argument. The reason Object() shows the thunk and Series() doesn't is because
Series() chooses to evaluate its arguments. That is, functions are given thunks
and can choose themselves whether or not they want to evaluate them.

Confusing? It sure is. Let's go over some examples to try to make it make sense.

##### Print()

```
>> Print(Object(1 2 3))
THUNK|...|THUNK
[]
>> Log(Object(1 2 3))
[1.0 2.0 3.0]
[]
```
Print() is a function which prints its arguments as numbers and, importantly,
**does not** evaluate them. We can see how when given a thunk as an argument,
Print() can simply choose not to evaluate it.

On the other hand Log() is a function which is identical to Print(), except that
it **does** evaluate its arguments.

##### Set()

Set() is a function which takes a variable, and replaces its contents with an
evaluated statement. It will also return the variable.
```
>> Set(x 1)
1.0
>> Print(x)
1.0
[]
```
There is also a non-evaluating equivalent Copy(), but you will probably not be
using it very often.
```
>> Copy(y 1)
1.0
>> Print(y)
1.0
[]
```
The reason why Set() is very useful is specifically **because** it evaluates.
It's arguably more important than the whole varible setting thing.

The reason why this is so important is because unlike languages like Lisp, there
is no operator or language feature which allows you to control evaluation
manually. The only way to evaluate anything in Re-time is:
- Have it be the highest level expression in a program.
- Have it as an argument to a function which is evaluated.

For example, we **can** use Print() with objects, as long as the object has been
evaluated beforehand.
```
>> Print(Object(1 2 3))
THUNK|...|THUNK
[]
>> Copy(x Object(1 2 3))
THUNK|...|
>> Print(x)
THUNK|...|
[]
>> Set(x Object(1 2 3))
[1.0 2.0 3.0]
>> Print(x)
[1.0 2.0 3.0]
[]
```
Recall the definition of objects earlier. They could internally either be lists
of symbols, thunks or built-ins. In this example, when we use Copy(), we store
**a thunk** in the x object. Then, when we use Set(), we store **a list of
symbols** in the object.

In some warped perception of reality, you could still argue that Re-time objects
are just lists of symbols, but practically it is much more important to
acknowledge that they can also be thunks.

#### Evaluation

So what is evaluation? Evaluation is an operation which will do the following to
an object:
- If it is a list of symbols, it will evaluate all of its members and return
  the value of the last one. This may be recursive.
- It it is a built-in function, it will call it.
- If it is a thunk, it will first interpret it (??) and then evaluate it. What does
  this mean? Who knows.

Evidently evaluation is actually quite arbitrary, but from this list of rules
forms a language which works. Being completely honest, I've never fully managed
to grasp how this all works. It just takes some experimenting to get used to and
a lot of trial and error, which is not particularly pleasant due to the lack of
types or an ide.

Now that we've gone over evaluation, there are only a few loose threads we need
to look at.

## Object creation

To create a variable containing the **value** 1 do `Set(x 1)`. Where is the
variable created here? Simple: when needed. Whenever a variable is mentioned
which does not yet exist in the current scope, it is automatically created at
the current scope. By default its value will simply be an empty object.
```
>> Print(anything)
[]
[]
```
*However*, variables can also be initialized with a default value. There is
always an **arg state**, which is simply a list in the current scope which
stores some variables. For example, if the current arg state stores a variable
with the value of 5, referencing a nonexistent identifier will create an entry
in the symbol table with the name which references the same variable. That is,
it will create a variable which shares the same value as the one in the arg
state.

That is quite peculiar, you might think, but there is a good reason for it
existing: custom functions.

## Custom functions

So far we've gone over running single lines of code using built-in functions.
But there's a reason they're called built-ins: to differentiate them from
Re-time functions. Re-time does support structured programming and creating
custom functions, and you should technically be able to figure out how to create
one using everything you've learned so far. But don't worry, we'll still go over it
because its not very obvious.

A function is simply a thunk. To see how this is useful let's go over some
increasingly complex examples.

### Custom Print()

Lets start with a function that does something: print a funny message. We'll
create a function that will print "Hello world!" for you, so you don't need to
type it yourself.
```
>> Copy(Greet Put("Hello world!")
THUNK|...|
```
Now whenever you type Greet() you will get the message printed to stdout, how
fun.

Copy() will copy the value of its second argument into its first, and since
functions are given thunks, it will copy the thunk `Put("Hello world!")` into
the variable. Later, whenever you call Greet(), its thunk will be interpreted
(??) and then evaluated, calling Put().

### More lines

What if we want to do multiple things? Well thankfully if you remember the
definition of evaluation, it will evaluate **all** of its members. All we need
to do is create an object with multiple members.
```
>> Set(Welcome Object(Put("Hello!") Put("Welcome!")))
[THUNK|...|THUNK THUNK|...|THUNK]
```
This function will print both "Hello!" and "Welcome!".

Set() will copy the **evaluated** value of its second argument into its first.
In this case, it will evalute Object(), but since evaluation only goes one layer
deep (usually), neither of the put statements will be evaluated and it will
instead result in two thunks. Later when Welcome() is called, the object will be
evaluated, and it will then evaluate both thunks, calling them both.

### Arguments

What about arguments? Well this is why the arg state exists. When you evaluate a
function it will place its arguments into the arg state before evaluating it.
That might sound kind of hard to understand, so lets look at this simple
example.
```
>> Copy(Double *(x 2))
THUNK|...|THUNK
```
When Double(2) is called, before evaluating *(x 2) it will first look at the
arguments to *(x 2). Since x is not defined (hopefully) in the scope of the
function call, it will initialize it from the current arg state. Assuming that
you called Double() with a value, this is what will be given to the
multiplication function.
```
>> Double(2)
4.0
>> Double(4)
8.0
```

### Recursion

For a recursion example we will look at a Pow() function.
```
Set(Pow Object(
    Nil(n k)
    If(=(k 1)
            n
        Series( Set(x -(k 1))
                Set(r Pow(n x))
                *(n r)))))
```
As an argument for Set() we give Object(), since we need to have multiple lines
of code. First we call Nil() with the arguments n & k we want the function to
have.

Nil() is a function which does not do anything. This can be quite useful in
Re-time, since sometimes we want somewhere to place arguments and in a specific
order before using them.

After we've defined our arguments, we do a conditional to check if k = 1. If()
is a function which will either evaluate its second or third argument depending
on the result of the first one. In this case the true clause is simply n.
Since Re-time functions will return the value of the last evaluated expression,
and the if statement is the last statement, the function will return the value
of n, assuming k = 1.

If k does not equal 1, it will instead evaluate the Series(...) expression. This
expression will create a few local variables, one of which will recursively call
Pow(), and then return a value.

In the end, this will all come together to create a working function.
```
>> Pow(2 4)
16.0
```

## Syntax oddities

We've now gone over everything **needed** to write Re-time code. All that's left
is a few minor language features and some library bloat.

### Comments

Comments in Re-time start with `#` and continue for the rest of the line.
```
Series(#Begin
	# Print Hello
	Put("Hello")
	# Bloat!
	Put("world")
)
```
There are no other types of comments in Re-time.

### Call-calls

Call-calls are a weird, hard to explain feature that is basically just this.
```
>> Object(1 2 3)
[1.0 2.0 3.0]
>> Object(1 2 3)()
3.0
```
Just know that you can add extra parentheses at the end of expresssions and it
changes how they work. This might seem useful, but it doesn't quite work how you
would expect and I haven't found almost any use cases for this.

The one use case for this is in loops.
```
Set(i 0)
While(<(i 10) Object(Set(i +(i 1))
                     Print(i))())
```

Overall it's just something to keep in mind.

### Optional arguments

Since arguments in Re-time functions just provide context to the arg state used
to initialize new variables, there is no way to add "mandatory" arguments. You
can check if args are empty, but they could also be provided empty objects
purposefully.

In the same vain, no standard library functions will (or should) throw errors if
you fail to provide arguments or provide too many. There is no technical reason
for this, it's just done for consistency.

## Fin

This is it. You are now a Re-time expert! You have read all the documentation
that exists for an entire programming language!

Where to go now? Well, you can head over to the [reference](/reference.md) to
get information about the standard library, but otherwise that's about it.

I hope you enjoy working with Re-time. If you end up writing any (even very
small) programs, be sure to let me know!
