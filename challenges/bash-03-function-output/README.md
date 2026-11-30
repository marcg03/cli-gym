# Answer: Get a value out of a function

```sh
double() { echo $(( $1 * 2 )); }
n=$(double 21)
echo "n is $n" > out.txt
```

- To return data, a function prints it, and the caller captures it with `$(...)`.
- `$(...)` runs in a subshell, so variables set inside the function there don't
  reach the caller.

**Remember:** print the value, capture it with `$(f)`.
