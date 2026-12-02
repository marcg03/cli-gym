# Answer: Force a value

```nix
{ lib, ... }:
{
  timeZone = lib.mkForce "UTC";
}
```

- `mkForce` is priority 50, so it beats every plain definition (100) of the
  option. Use it when you can't change the module you're overriding, such as
  one from nixpkgs or another flake.
- Two `mkForce` with different values conflict again.

**Remember:** `lib.mkForce` beats plain definitions.
