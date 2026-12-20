# Answer: Find what the kernel runs first

```sh
lsinitrd /run/booted-system/initrd | grep ' init -> '
basename TARGET > out.txt
```

- Kernel: after unpacking the initramfs into rootfs it execs `/init` as PID 1
  (`rdinit=` changes it). That is its last decision; everything after is
  userspace.
- Userspace: on this NixOS `/init` is a link to `systemd` itself, running
  in the initrd (older NixOS used a shell script, `stage-1-init.sh`; that
  scripted initrd has been removed). It mounts the real root, then
  `switch_root`s to it and execs the system's init.
- With no `/init`, the kernel mounts `root=` itself and tries `init=`, then
  `/sbin/init`, `/etc/init`, `/bin/init`, `/bin/sh`.

- `cpio -tv` alone shows only the early microcode archive at the front of
  the file; `lsinitrd` and `3cpio -tv` list every archive.

**Remember:** list the initrd (`lsinitrd`): `init -> ...` is PID 1's first program.
