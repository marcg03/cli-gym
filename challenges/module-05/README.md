# Answer: Make a value a default

```nix
{ lib, ... }:
{
  timeZone = lib.mkDefault "Europe/Bucharest";
}
```

- Every definition has a priority; the lowest number wins, and two different
  values at the same priority are a conflict. Plain definitions are 100,
  `mkDefault` is 1000, an option's `default` is 1500.
- `mkDefault` is how shared modules say "unless a host says otherwise". The
  module now needs `{ lib, ... }:` to get `lib`.

**Remember:** `lib.mkDefault` in the shared module.
