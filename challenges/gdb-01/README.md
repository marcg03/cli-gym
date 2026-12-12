# Answer: Find where a program crashes

```sh
gdb -q -batch -ex run -ex bt ./walk 2>/dev/null | sed -n 's/^#0 .* in \([a-z_]*\) .*/\1/p' > out.txt
```

- `-batch -ex CMD` runs gdb commands without the prompt. `bt` (backtrace) lists
  the calls that led to the crash, innermost (`#0`) first.

**Remember:** `gdb -batch -ex run -ex bt ./prog`.
