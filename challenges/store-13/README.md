# Answer: Old dev shells that won't go

```sh
nix-store --gc --print-roots | grep direnv
rm -rf old/api/.direnv old/site/.direnv
nix store gc
```

- direnv with nix-direnv keeps a GC root per project in its hidden `.direnv`
  folder, so your dev shells survive GC. Abandoned projects keep theirs forever.
- `nix-store --gc --print-roots` stays legacy: the new CLI can't list roots.
- Deleting the whole project folder works too: the root becomes stale and GC
  drops it.

**Remember:** stale dev shells live in `.direnv`: `--print-roots | grep direnv`.
