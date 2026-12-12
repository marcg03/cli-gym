# Answer: Search many files without file names

```sh
grep -h ERROR logs/*.log > out.txt
```

- grep prints `file:` before each match when it searches more than one file;
  `-h` drops it (`-H` forces it). In ls, du, df, free and sort, `-h` means human
  sizes instead, and in many other tools it is help.

**Remember:** `grep -h` = no file names; `ls/du/df/sort -h` = human sizes.
