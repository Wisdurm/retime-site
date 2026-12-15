# Including()

The `Including()` function is Re-time's module functionality; this function is
how you run code from other files. The function will first run the file
specified in the first argument, and following that, it will evaluate the second
argument in the same **scope**.

## Try it
```
# For this example we will use the Map and Double functions defined in
# examples/functional.rnt

# First we run Including()
# This will run the file examples/functional.rnt from the current directory
Including("examples/functional.rnt"

# Since functional.rnt finishes by printing some messages, we should see:
# [6.0 8.0 1.0]
# at the beginning of the ouput

# Now it is time for the body
# Since we want to run multiple lines of code, we will use Series() to pack
# everything into one argument
Series(

# We can now use the Map() and Double() functions defined in functional.rnt
	Set(zs Object(10 20 30))
	Set(rs Map(Double zs))
	# Print [20.0 40.0 60.0]
	Print(rs)))

# However these functions will ONLY work inside the function body
# Including() DOES NOT modify the global scope
```
