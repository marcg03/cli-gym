# Answer: Get only the number

```sh
wc -l < poem.txt > out.txt
```

- `< file` feeds a file to a command's standard input, the way `>` takes its output.
- Reading from standard input, wc doesn't know any file name, so it prints just
  the number.

**Remember:** `wc -l < file` prints the bare count.
