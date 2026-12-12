# Answer: Accept extra arguments

```nix
let f = { name, ... }: lib.toUpper name; in f (import ./data.nix)
```

- Without `...`, calling `{ name }:` with `port` fails: `called with unexpected
  argument 'port'`. `args@{ name, ... }:` also names the whole set.

**Remember:** `...` accepts extra attributes, `args@` names them.
