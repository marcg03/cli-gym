# Answer: Find a build that isn't reproducible

```sh
for a in report summary index stats; do
  nix build -f pkgs.nix $a --rebuild >/dev/null 2>&1 || echo $a
done > out.txt
```

- `--rebuild` builds an already built path again and compares: `may not be
  deterministic: output ... differs`.
- Legacy: `nix-build pkgs.nix -A $a --check`.
- Here stats writes the machine's uptime into its output. Timestamps, random
  numbers and build paths are the usual causes.

**Remember:** `nix build --rebuild` = is it reproducible?
