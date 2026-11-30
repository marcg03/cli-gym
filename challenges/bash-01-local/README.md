# Answer: Keep a variable inside a function

```sh
x=outer
f() { local x=inner; }
f
echo "$x" > out.txt
```

- Variables in bash are global by default: without `local`, f overwrites x.
- `local` makes a variable that exists only while the function runs.

**Remember:** use `local` for every variable inside a function.
