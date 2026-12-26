# Answer: Match a call with one exact argument

```sh
rg -n 'Unload\w+\(m\)' > out.txt
```

- The rg pattern is a regex, so `(m)` is a group that matches just `m`. `\(` and
  `\)` are the characters themselves.
- Without the backslashes, `Unload\w+(m)` finds `UnloadItem` and misses the calls.
- `-F` can't do this one: it would also make `\w+` plain text.

**Remember:** `\(` is a parenthesis, `(` starts a group.
