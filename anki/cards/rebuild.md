# NixOS system settings

## nix-gc (medium)
In `nix.gc`, what do `automatic`, `dates` and `options` each do?
---
The `nix-gc` service (running `nix-collect-garbage` with `options`) exists
whenever Nix is enabled, so `systemctl start nix-gc` works anyway.
`automatic = true` adds the `nix-gc` timer, which starts it at `dates`
(default `"03:15"`, daily; `"weekly"` or any systemd calendar spec).
Without `options` such as `--delete-older-than 14d`, it deletes no
generations and frees little.
