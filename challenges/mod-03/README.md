# Answer: Load a module

```sh
modprobe dummy
lsmod | grep dummy
```

- `modprobe` finds the module under `/lib/modules/$(uname -r)` (NixOS:
  `/run/booted-system/kernel-modules/lib/modules/$(uname -r)`) and loads what it
  depends on first. `insmod` takes a file path and loads no dependencies.
- `dummy` creates a fake network interface, `dummy0` (see `ip link`).

**Remember:** `modprobe name` loads, `lsmod` lists.
