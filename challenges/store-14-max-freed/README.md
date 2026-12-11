# Answer: Free only some space

```sh
nix store gc --max 2M
```

- GC deletes dead paths in no particular order and stops once it has freed
  that much. Useful when the disk is full and a full GC would take long.
- Legacy: `nix-collect-garbage --max-freed 2M`.
- Nix can do it by itself: `min-free` and `max-free` in nix.conf start a GC
  during builds when free space drops below `min-free`.

**Remember:** `nix store gc --max` = free just enough.
