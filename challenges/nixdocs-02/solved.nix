# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  environment.systemPackages = [ pkgs.man-pages ];
}
