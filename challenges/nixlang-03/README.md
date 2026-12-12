# Answer: An attribute that is not there

```nix
inherit (inputs) disko sops-nix impermanence;
...
modules = [ disko.module sops-nix.module ];
```

- "attribute 'sops' missing" names the attribute; the input is called
  `sops-nix`. Recent Nix adds "Did you mean ...?".
- The error points at the line that uses the value, not at the `inherit`:
  bindings are lazy, so a wrong name that is never used never fails.

**Remember:** "attribute 'x' missing" = check the real name of the set's keys.
