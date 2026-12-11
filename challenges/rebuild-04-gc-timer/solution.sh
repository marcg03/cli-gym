cat > /etc/nixos/configuration.nix <<'CFG'
# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
CFG
nixos-rebuild switch
