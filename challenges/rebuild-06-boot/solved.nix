# This VM's NixOS configuration. Rebuild it with nixos-rebuild.
{ config, pkgs, ... }:
{
  boot.kernelParams = [ "nowatchdog" ];
}
