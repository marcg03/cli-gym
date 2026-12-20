# Answer: Fix a script that says every module is loaded

```sh
while read -r m; do
  if [ -e "/sys/module/$m/initstate" ] ||                          # loaded .ko
     [ "$(modinfo -F filename "$m" 2>/dev/null)" = "(builtin)" ]; then  # built in
    echo "$m"
  fi
done < mods.txt
```

- `modinfo` is userspace and reads files only: a `.ko` on disk, or
  `modules.builtin.modinfo`. Success means installed, not loaded.
- Loaded is a question for the kernel: `/proc/modules` (`lsmod`) or
  `/sys/module/<mod>/initstate`, which only a loaded `.ko` has.
- Built-in is always active, but `lsmod` never lists it, and
  `/sys/module/<mod>` exists only for some built-ins.

**Remember:** `modinfo` answers "installed?", the kernel answers "loaded?".
