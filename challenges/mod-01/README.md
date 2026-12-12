# Answer: Check if a module is loaded

```sh
for m in veth bridge; do lsmod | grep -qw "^$m" && echo yes || echo no; done > out.txt
lsmod                  # every loaded module: name, size, used by
lsmod | grep veth       # a line: loaded
lsmod | grep bridge     # nothing: not loaded
```

```sh
{ lsmod | grep -q '^veth ' && echo yes || echo no
  lsmod | grep -q '^bridge ' && echo yes || echo no; } > out.txt
```

- A driver built into the kernel instead of as a module never shows in `lsmod`;
  it is listed in `modules.builtin`, under `/lib/modules/$(uname -r)/` on most
  distributions and `/run/booted-system/kernel-modules/lib/modules/$(uname -r)/`
  on NixOS.

**Remember:** `lsmod | grep name`.
