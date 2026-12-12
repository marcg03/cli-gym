# Answer: Read an environment variable

```sh
. ./env.sh; nix eval --raw --impure --expr 'builtins.getEnv "GREETING"' > out.txt
nix eval --raw --impure --expr 'builtins.getEnv "GREETING"'
```

- Evaluation is pure by default: `getEnv` returns `""`, and absolute paths and
  the current time are off limits. `--impure` lifts that. Flakes are always
  pure.

**Remember:** pure eval hides the environment; `--impure`.
