# Answer: Find what the kernel runs first

```sh
zstd -dc < /run/booted-system/initrd | cpio -tv 2>/dev/null | grep 'init -> '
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

**Remember:** `cpio -tv` on the initrd: `init -> ...` is PID 1's first program.
