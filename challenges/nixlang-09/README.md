# Answer: Merge nested sets deeply

```nix
let lib = import <nixpkgs/lib>; d = import ./data.nix;
in lib.recursiveUpdate d.base d.extra
```

- `//` is shallow: `extra.db` replaces all of `base.db`, losing `host`.
  `lib.recursiveUpdate` merges nested sets.

**Remember:** `//` is shallow; `lib.recursiveUpdate` is deep.
