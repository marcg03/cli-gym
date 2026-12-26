# Answer: Skip several folders at once

```sh
find app \( -name node_modules -o -name .venv \) -prune -o -type f -print > out.txt
```

- The group is one test: "is it called this or that?". If so, `-prune`;
  otherwise (`-o`), if it is a file, print it.
- Without the brackets, AND binds tighter: `-name node_modules -o -name .venv
  -prune` prunes only `.venv`.

**Remember:** `\( -name A -o -name B \) -prune -o ... -print`.
