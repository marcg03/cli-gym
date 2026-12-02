# Answer: Find a build that isn't reproducible

```sh
for a in report summary index stats; do
  nix-build pkgs.nix -A $a --check >/dev/null 2>&1 || echo $a
done > out.txt
```

- `--check` builds an already built path again and compares: `may not be
  deterministic: output ... differs`. `nix build --rebuild` is the new form.
- Here stats writes the machine's uptime into its output. Timestamps, random
  numbers and build paths are the usual causes.

**Remember:** `nix-build --check` = is it reproducible?
