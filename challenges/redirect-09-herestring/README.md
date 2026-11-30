# Answer: Feed a string as input

```sh
tr a-z A-Z <<< 'make it loud' > out.txt
```

- `<<< text` feeds one string, plus a newline, to standard input. It's bash's
  short form of `echo 'make it loud' | tr a-z A-Z`.

**Remember:** `cmd <<< 'text'` feeds a string.
