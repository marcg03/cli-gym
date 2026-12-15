# Answer: Show the lines before a match

```sh
grep -B 2 panic kernel.log > out.txt
```

- Groups of context that don't touch are separated by a `--` line;
  `--no-group-separator` drops it, `--group-separator=X` changes it.

**Remember:** `-B N` before, `-A N` after, `-C N` both.
