# Answer: Port a stage 1 script to systemd

```nix
boot.initrd.systemd.services.gym-hello = {
  wantedBy = [ "initrd.target" ];
  script = "echo gym stage 1 > /dev/kmsg";
};
```

- Since NixOS 26.05 the initrd runs systemd by default, and the old
  scripted one is being removed. The shell hooks (`preLVMCommands`,
  `postDeviceCommands`, `postMountCommands`...) are gone; stage 1 work
  becomes units, with the same options as `systemd.services`.
- Order it with `after`/`before` (for example `before = [
  "sysroot.mount" ]`); `bootup(7)` describes the initrd targets.

**Remember:** stage 1 hooks become `boot.initrd.systemd.services`.
