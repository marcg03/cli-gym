# Answer: Show each CPU separately

```sh
top -b -n 1 -1 > out.txt
```

- `-1` switches the `%Cpu(s)` line to one `%Cpu0`, `%Cpu1`... line per CPU
  (reversing what toprc remembers). Interactive: `1`.
- A single busy thread shows as 100% on one CPU but only 100/N % in the
  combined line.

**Remember:** `top -1`, `1` inside.
