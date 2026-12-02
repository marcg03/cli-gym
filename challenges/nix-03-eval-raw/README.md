# Answer: Print a string without quotes

```sh
nix eval --raw -f config.nix url > out.txt
```

- `--raw` prints a string as is: no quotes, no escapes, no newline. Use it in
  shell scripts: `url=$(nix eval --raw ...)`.

**Remember:** `nix eval --raw` for strings.
