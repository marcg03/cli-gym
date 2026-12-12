# Answer: Apply a change at the next boot

In `/etc/nixos/configuration.nix`: `boot.kernelParams = [ "nowatchdog" ];`, then

```sh
nixos-rebuild boot
```

- `boot` builds the system and adds a generation, which becomes the boot
  loader's default entry, but activates nothing: the running system and its
  services stay as they are until you reboot. For kernel, initrd and other
  boot-time changes, or to avoid restarting services now.
- Here the VM has no boot loader (nixos-rebuild warns about it) and always
  boots the drill's system; on your machine, reboot to use it.
- `cat /run/current-system/kernel-params` vs
  `/nix/var/nix/profiles/system/kernel-params`: running vs next boot.

**Remember:** `nixos-rebuild boot`: next boot only.
