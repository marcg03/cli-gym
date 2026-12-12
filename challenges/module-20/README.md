# Answer: Refuse a bad configuration

```nix
config.assertions = [ {
  assertion = !cfg.passwordLogin || cfg.port != 22;
  message = "ssh: no password login on port 22";
} ];
```

- NixOS stops the build with every failed assertion's message. `warnings`
  (a list of strings) only prints them.
- Use `lib.mkIf` for the condition of `warnings`, or a list built with
  `lib.optional`.

**Remember:** `assertions = [ { assertion = ...; message = "..."; } ]`.
