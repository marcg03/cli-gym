# Answer: Fix a program that is missing in a chroot

```sh
ldd /srv/jail/bin/hello       # libc.so.6 => /nix/store/...-glibc/lib/libc.so.6
                              # /nix/store/...-glibc/lib/ld-linux-x86-64.so.2
cp --parents $(ldd /srv/jail/bin/hello | grep -o '/nix/store/[^ ]*') /srv/jail
chroot /srv/jail /bin/hello   # Hello, world!
```

- "No such file or directory" for a file that exists means its ELF interpreter
  (the dynamic loader) or a library is missing: inside the chroot, the paths
  `ldd` shows must exist too. `cp --parents` recreates them.

**Remember:** ENOENT on an existing binary: the loader or a library is missing.
