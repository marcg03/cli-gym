# Answer: Merge two sets

```nix
let d = import ./data.nix; in d.defaults // d.overrides
```

- `a // b` merges two sets; on a clash the right side wins.

**Remember:** `//`, right side wins.
