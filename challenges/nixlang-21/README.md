# Answer: Know which name wins

```nix
let port = 1; in with (import ./data.nix); port     # gives 1, not 8080
let port = 1; d = import ./data.nix; in d.port      # gives 8080
```

- `with set;` brings attributes into scope, but never shadows a name that's
  already bound by `let` or a function argument. Explicit access avoids the
  surprise.

**Remember:** `with` never shadows `let`.
