# Answer: Search several files at once

```sh
grep TODO *.md > out.txt
```

- The shell expands `*.md` to every matching file name, in alphabetical order.
- With more than one file, grep puts the file name and a colon before each line:
  `monday.md:TODO ...`.

**Remember:** `grep pattern *.md` searches many files and names them.
