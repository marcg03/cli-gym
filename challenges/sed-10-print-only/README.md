# Answer: Print only some lines

```sh
sed -n '/WARN/p' build.log > out.txt
```

- `-n` stops sed from printing every line by itself.
- `p` (print) prints the line. With an address, only the matching lines are printed.
- Without `-n`, `p` prints matching lines twice.

**Remember:** `sed -n '/pattern/p'` works like grep.
