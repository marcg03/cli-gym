Building `configuration.nix` fails: stage 1 (the initrd) now runs systemd,
which does not support `boot.initrd.postDeviceCommands`. Run the same command
in a stage 1 service named `gym-hello` instead.

(The gym checks this by evaluating `configuration.nix`. Nothing is built or
activated here, so there is no `nixos-rebuild` or `systemctl` to run.)
