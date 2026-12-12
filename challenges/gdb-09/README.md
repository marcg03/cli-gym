# Answer: Print a heap array

```sh
gdb -q -batch -ex 'break free' -ex run -ex up -ex 'print *readings@12' ./sensor 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
```

- `print readings` shows only the pointer. `*p@N` prints N elements from p;
  `p/x` hex, `set print pretty on` for structs. A breakpoint on a library
  function (`free`) plus `up` lands you in the caller.

**Remember:** `print *ptr@len`.
