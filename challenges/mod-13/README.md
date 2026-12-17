# Answer: Tell built-in modules from loadable ones

```sh
b=/run/booted-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin
for m in unix dummy ipv6 veth firmware_class; do
  grep -q "/$m\.ko$" "$b" && echo builtin || echo loadable
done > out.txt          # builtin loadable builtin loadable builtin
```

- `modules.builtin` lists every module compiled into the kernel, as paths
  (`kernel/net/unix/unix.ko`). It sits in `/lib/modules/$(uname -r)/` on
  most distributions; NixOS has no `/lib/modules`.
- `lsmod` can't tell: it only lists loaded loadable modules, so `dummy`
  (not loaded) and `unix` (built in) both miss. `/sys/module/<mod>` can't
  either: built-in `firmware_class` has one, like loaded `veth`.
- `modinfo -F filename <mod>` prints `(builtin)` for a built-in, and
  `modprobe -r` refuses with "Module ... is builtin".

**Remember:** `modules.builtin`, next to the kernel's modules.
