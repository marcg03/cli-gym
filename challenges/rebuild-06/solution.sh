cat > /etc/nixos/configuration.nix <<'CFG'
# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  boot.kernelParams = [ "nowatchdog" ];
}
CFG
nixos-rebuild boot
