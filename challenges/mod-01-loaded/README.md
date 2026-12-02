# Answer: Check if a module is loaded

```sh
lsmod                  # every loaded module: name, size, used by
lsmod | grep veth
```

- A driver built into the kernel instead of as a module never shows in `lsmod`;
  look in `/lib/modules/$(uname -r)/modules.builtin`.

**Remember:** `lsmod | grep name`.
