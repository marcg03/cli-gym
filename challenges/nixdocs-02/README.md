# Answer: No page for a C function on NixOS

In `/etc/nixos/configuration.nix`:

```nix
environment.systemPackages = [ pkgs.man-pages ];
```

```sh
nixos-rebuild switch
```

- NixOS ships the pages of the packages you install (their `man` outputs),
  not the Linux man-pages project: sections 2 (system calls), 3 (library
  functions), 4, 5 and 7 come from `pkgs.man-pages`. `pkgs.man-pages-posix`
  adds the POSIX pages (sections 0p, 1p, 3p).
- `documentation.dev.enable = true` adds the developer pages of installed
  packages (their `devman` outputs).

**Remember:** `pkgs.man-pages` for sections 2 and 3.
