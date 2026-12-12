# Answer: Rename an option, keep old configs

```nix
imports = [ (lib.mkRenamedOptionModule [ "app" "greeting" ] [ "app" "message" ]) ];
```

- It declares the old option, forwards its value, and adds a warning. NixOS
  uses it for every renamed option; `mkRemovedOptionModule` turns a removed
  one into an error with a message, `mkAliasOptionModule` forwards with no
  warning.

**Remember:** `lib.mkRenamedOptionModule [ old ] [ new ]` in imports.
