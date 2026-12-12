# Answer: Free old generations with the new nix CLI

```sh
nix profile wipe-history --profile ./system
nix store gc
```

- `nix store gc` is `nix-store --gc`: it only deletes what no root holds, and
  every old generation is a root. `nix-collect-garbage -d` deletes old generations
  first; in the new CLI that is a separate step, `nix profile wipe-history`
  (`--older-than 14d` to keep recent ones).
- `nix profile history` lists generations like `nix-env --list-generations`;
  `nix profile rollback` is `nix-env --rollback`.

**Remember:** `nix store gc` keeps old generations; `nix profile wipe-history` first.
