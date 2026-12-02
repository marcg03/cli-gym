# Answer: Find a module's file

```sh
modinfo dummy          # everything: filename, description, depends, parameters
modinfo -n dummy > out.txt       # only the file name
```

- Modules are files under `/lib/modules/$(uname -r)/kernel/`, often compressed
  (`.ko.xz`). On NixOS they live in the store, linked from
  `/run/booted-system/kernel-modules/lib/modules/`.
- `modinfo -F field` prints one field, such as `depends` or `license`.
- `modinfo -p` lists the parameters.

**Remember:** `modinfo -n name` gives the file.
