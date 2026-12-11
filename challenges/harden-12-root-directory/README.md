# Answer: Run a service in another root folder

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   RootDirectory=/srv/root
#   BindReadOnlyPaths=/nix/store
systemctl restart app
```

- `ExecStart=` is looked up inside the new root, and so is every library. On
  NixOS the program lives in `/nix/store`, so bind it in (other distros copy or
  bind `/usr`).
- `MountAPIVFS=yes` adds `/proc`, `/sys` and `/dev`; `RootImage=` takes a disk
  image instead of a folder.

**Remember:** `RootDirectory=`: the program and its libraries must be inside.
