# Answer: nix run can't find the program

```nix
tool = tool "tool-1.0" { ...; meta.mainProgram = "tool-cli"; };
```

- Without an app, `nix run` runs `bin/<meta.mainProgram>`, else
  `bin/<pname>` (here "tool", from the name tool-1.0).
- In nixpkgs, packages whose program differs from their name set
  `meta.mainProgram`; `lib.getExe pkg` reads it too.

**Remember:** `meta.mainProgram` = what `nix run` and `lib.getExe` run.
