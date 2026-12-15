# Answer: List processes by memory use

```sh
top -b -n 1 -o %MEM > out.txt
```

- `-o FIELD` sorts by any column, named as in the header (`%MEM`, `RES`,
  `%CPU`, `TIME+`, `PID`); `top -O` lists the names. A leading `+` forces high
  to low, `-` low to high: `-o -PID`.
- Without it top sorts by `%CPU`, so a big idle process sits far down.
- `%MEM` is RES as a share of total RAM, so `-o RES` gives the same order.

**Remember:** `top -b -n 1 -o %MEM`.
