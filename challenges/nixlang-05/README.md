# Answer: Find a syntax error

```sh
nix-instantiate --parse ssh.nix
```

It reports "syntax error, unexpected ';', expecting end of file" at line 8: the
`};` there closes the whole file early, so the braces don't match. Delete that line.

- `--parse` checks syntax only, without evaluating, so it works on a single
  module that can't be evaluated alone. `nixfmt` fails on the same files.
- This stays legacy: the new CLI has no parse-only command.
- The position is where the parser gave up; misleading indentation hides the
  real mismatch earlier.

**Remember:** `nix-instantiate --parse file.nix`.
