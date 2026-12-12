# Answer: Save terminal settings

```sh
stty -g > saved.txt
stty "$(cat saved.txt)"     # later, to restore
```

- `stty -g` prints every setting as one line of colon-separated hex numbers
  that `stty` takes as an argument.
- Scripts do `saved=$(stty -g)` before changing the terminal and `stty
  "$saved"` in a `trap ... EXIT`.

**Remember:** `stty -g` saves, `stty "$saved"` restores.
