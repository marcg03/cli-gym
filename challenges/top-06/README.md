# Answer: Keep long command lines whole

```sh
top -b -n 1 -c -w 512 > out.txt
```

- Written to a file or pipe, top's lines stop at 80 columns, whatever your
  terminal's width, and cut text ends in `+`. `-w N` sets the width, up to
  512; `-w` alone uses `$COLUMNS` if it is exported.
- `-c` is what puts command lines there in the first place.
- So `top -b | grep` can miss what sits past column 80.

**Remember:** `top -b -c -w 512`.
