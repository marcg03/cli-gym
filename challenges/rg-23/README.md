# Answer: A search that stops with an error

```sh
rg -n 'free\(' > out.txt
```

- In a regex `(` opens a group, and this one never closes. `\(` is the character.
- `rg -n -F 'free('` works too: with `-F` nothing in the pattern is special.
- An error is the lucky case. `free(p)` is a valid regex, so rg reports no problem
  and looks for `freep`.
- The quotes don't help here: they stop the shell from reading `(`, and rg still
  gets it.

**Remember:** `unclosed group` means a `(` needs `\(` or `-F`.
