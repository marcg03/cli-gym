cat > /etc/nixos/configuration.nix <<'CFG'
# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  time.timeZone = "Europe/Zurich";
}
CFG
nixos-rebuild test
