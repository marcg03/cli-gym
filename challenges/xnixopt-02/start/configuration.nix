{ lib, pkgs, ... }:
{
  nixpkgs.hostPlatform = "x86_64-linux";
  boot.loader.systemd-boot.enable = true;
  fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };
  systemd.services.report = {
    script = "echo report";
  };
  system.stateVersion = "26.05";
}
