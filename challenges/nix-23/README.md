# Answer: A function argument without a value

```sh
nix eval -f area.nix result --arg width 6 > out.txt
```

- To auto-call a function, the CLI needs a value for every argument:
  from `--arg`/`--argstr`, or the default (`width ? 1`). `--arg` takes a
  Nix expression (a number here), `--argstr` a string.

**Remember:** "argument without a value" → `--arg NAME EXPR`.
