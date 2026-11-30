# Answer: Split and join strings

```nix
lib.concatStringsSep " | " (lib.splitString "," s)
```

- nixpkgs `lib` has the string tools: `splitString`, `concatStringsSep`,
  `hasPrefix`, `removeSuffix`, `replaceStrings` (also a builtin), `toUpper`.

**Remember:** `lib.splitString`, `lib.concatStringsSep`.
