# Answer: List the files that lack a line

```sh
grep -rL SPDX-License src > out.txt
```

- `-L` (`--files-without-match`) lists files where nothing matched; `-l`
  lists files with a match. `grep -lv` is not the same: it lists files with
  at least one line that doesn't match, nearly every file.

**Remember:** `grep -L`: files with no match.
