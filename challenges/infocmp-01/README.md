# Answer: Print a terminfo entry

```sh
infocmp alacritty > out.txt
```

- `infocmp TYPE` decompiles a terminfo entry back to its text source:
  names, then booleans, numbers and strings. With no argument, `$TERM`.
- `tic` compiles that text again, on this machine or another.

**Remember:** `infocmp TYPE` shows the entry.
