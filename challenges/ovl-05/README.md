# Answer: Fix an overlay mount that fails

```sh
dmesg | tail -2    # overlayfs: workdir and upperdir must reside under the same mount
mkdir -p /srv/ovl/work
mount -t overlay overlay -o lowerdir=/srv/ovl/lower,upperdir=/srv/ovl/upper,workdir=/srv/ovl/work /srv/ovl/merged
```

- The work folder is where overlayfs prepares files before moving them into
  the upper layer atomically, so it must be on the same file system. The
  kernel log says why a mount failed; `mount` only says "wrong fs type".

**Remember:** Overlay failures: read `dmesg`; workdir on the upper's file system.
