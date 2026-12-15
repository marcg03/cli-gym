# Answer: Run a script the way a clean CI would

```sh
cd site && nix develop -i -k HOME -c bash build.sh > ../out.txt
```

- Without `-i`, the dev shell adds its variables on top of yours, so the script quietly used `DEPLOY_TOKEN` and `EDITOR` from your shell. With `-i`, only the dev shell's own variables (here `DATABASE_URL`, plus `PATH` and the stdenv ones) and the kept ones exist.
- `-k` repeats: `-k HOME -k TERM`. `-u VAR` (`--unset-env-var`) drops one variable and keeps the rest.
- `nix shell` takes the same `-i`, `-k`, `-u`; `nix-shell --pure` is the legacy form (it keeps a few such as `HOME`, `USER`, `DISPLAY`).
- `-c CMD ARGS` (`--command`) runs one command instead of an interactive shell; it is a plain argument list, so use `-c bash -c '...'` for pipes.
- Userspace: Nix builds the new environment and execs bash with it.

**Remember:** `nix develop -i` (`--ignore-env`) starts the dev shell with an empty environment; `-k VAR` (`--keep-env-var`) lets one variable through.
