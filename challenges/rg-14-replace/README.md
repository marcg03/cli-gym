# Answer: Print a captured group

```sh
rg --no-filename -o -r '$1' '^version = "([^"]+)"' crates | sort > out.txt
rg -N --no-filename -o -r '$1' '^version = "([^"]+)"' crates
```

- `-r` replaces each match in the *output* (files are untouched); `$1` is the
  first group, `$name` a named one. With `-o`, only the replacement prints.

**Remember:** `rg -o -r '$1' 'pat(group)'`.
