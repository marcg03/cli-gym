# Answer: Carry a closure in one file

```sh
nix-store --export $(nix-store -qR ./result) > closure.nar
# on the other machine:
nix-store --import < closure.nar
```

- `--export` writes only the paths you name, so pass the whole closure.
- This stays legacy: the new CLI has no one-file closure format
  (`nix path-info -r` lists the closure too).
- Handy without network (USB stick, air-gapped machine). With network,
  `nix copy --to ssh://host ./result` does it in one step.

**Remember:** `nix-store --export $(nix-store -qR X)`.
