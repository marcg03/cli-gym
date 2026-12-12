# Answer: Add to a list from another module

```nix
{
  allowUnfreeList = [ "steam" "steam-unwrapped" ];
}
```

- Definitions of a `listOf` option from several modules are concatenated, so each
  module lists only its own entries. Nothing is overwritten.
- Types decide merging: lists concatenate, attribute sets merge key by key, and a
  `str` set twice is a conflict.

**Remember:** lists from several modules add up.
