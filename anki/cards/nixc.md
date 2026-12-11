# NixOS containers

## what
What are NixOS containers?
---
Whole NixOS systems declared inside the host's configuration
(`containers.NAME.config = { ... };`), run by systemd-nspawn as
`container@NAME.service`, sharing the host's read-only Nix store.

## security (medium)
How isolated are NixOS containers by default?
---
Not strongly: root inside is root outside unless `privateUsers` is set, and
the network is the host's unless `privateNetwork = true`. Use them for
convenience, not to contain untrusted code.

## network (medium)
How do you give a NixOS container its own network?
---
`privateNetwork = true` plus `hostAddress` and `localAddress` (a veth pair), or
`hostBridge`; `forwardPorts` maps host ports.

## declarative-vs-imperative (medium)
Declarative versus imperative NixOS containers?
---
Declarative ones live in the host's configuration and change with
`nixos-rebuild`; imperative ones are made with `nixos-container create NAME
--config ...` and updated with `nixos-container update`.

## bind-mounts (medium)
How do you share a host folder with a NixOS container?
---
`containers.NAME.bindMounts."/data" = { hostPath = "/srv/data"; isReadOnly =
true; };`
