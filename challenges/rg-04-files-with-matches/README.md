# Answer: List only the files that match

```sh
rg -l -F console.log
```

- `-l` lists matching files, `--files-without-match` the others, `-c` counts
  per file. `-F` takes the pattern literally: in a regex, `.` matches any
  character.

**Remember:** `-l` files, `-c` counts, `-F` literal.
