# Answer: Compare files ignoring whitespace changes

```sh
diff -w old.py new.py > out.txt
```

- `-w` ignores all whitespace, `-b` only changes in the amount of it, `-B`
  blank lines, `-Z` trailing space, `-i` case. Exit status: 0 same, 1
  different, 2 trouble.

**Remember:** `diff -w`: ignore all whitespace.
