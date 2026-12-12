cat > /etc/nixos/configuration.nix <<'CFG'
# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  documentation.man.cache.enable = true;
}
CFG
nixos-rebuild switch
