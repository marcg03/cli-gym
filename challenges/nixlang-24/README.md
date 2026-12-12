# Answer: Read JSON

```nix
(builtins.fromJSON (import ./data.nix)).version
```

- `fromJSON` parses, `toJSON` writes. With `builtins.readFile ./x.json` you can
  load JSON files: `lib.importJSON` does both.

**Remember:** `builtins.fromJSON`, `lib.importJSON`.
