{ lib, pkgs, ... }:
{
  nixpkgs.hostPlatform = "x86_64-linux";
  boot.loader.systemd-boot.enable = true;
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };
  boot.initrd.postDeviceCommands = "echo gym stage 1 > /dev/kmsg";
  system.stateVersion = "26.05";
}
