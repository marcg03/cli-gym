# Answer: Take named arguments with defaults

```nix
import ./data.nix { name = "shop"; }
```

- `{ name, port ? 8080 }:` takes a set: `name` is required, `port` has a default.
  Unknown attributes are an error unless the pattern ends with `...`.

**Remember:** `{ a, b ? default, ... }:`.
