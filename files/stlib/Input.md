# Input()

The `Input()` function suspends the program (when evaluated) until a line of
input has been received. The function will then return the input as a string.

## Try it
```
# Returns [109.0 111.0 105.0] with input "moi"
Input()

# Prints input
Put(Input())

# Convert input to number
Log(Read(Input()))

# Evaluate Input() immediately
Set(x Input())

# Delay evaluation until necessary
Copy(y Input())
Put("Not yet!")
Log(y)
```
