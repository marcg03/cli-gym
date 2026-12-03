Building `configuration.nix` fails: stage 1 (the initrd) now runs systemd,
which does not support `boot.initrd.postDeviceCommands`. Run the same command
in a stage 1 service named `gym-hello` instead.

