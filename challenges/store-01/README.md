# Answer: Measure a closure

```sh
nix path-info -S ./result | awk '{print $2}' > out.txt
nix path-info -Sh ./result      # the same, human readable
```

- `-S` (closure size) adds up the package and everything it refers to;
  `-s` is the package alone. Add `-r` to list every path of the closure.
- On your machine: `nix path-info -Sh /run/current-system` is the size of your
  whole system.

**Remember:** `nix path-info -Sh <path>` = closure size.
