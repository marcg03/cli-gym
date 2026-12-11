# Machine config for drills that use the real Nix daemon in the VM, with its
# build sandbox, offline: the store is the host's, read-only, under a tmpfs where
# builds go (the self-test VM has a writable store already). config is more
# NixOS config.
#
#   machine = import ../../lib/nix-vm.nix { };
{ config ? { } }:
{ lib, options, pkgs, ... }:
{
  imports = [ config ];
  config = lib.mkMerge [
    {
      nix.enable = lib.mkForce true;
      nix.settings.substituters = lib.mkForce [ ];
      nix.settings.experimental-features = [ "nix-command" ];
      nix.nixPath = [ ];
    }
    (lib.optionalAttrs (options ? microvm) {
      microvm.writableStoreOverlay = "/nix/.rw-store";
      fileSystems."/nix/.rw-store" = {
        device = "tmpfs";
        fsType = "tmpfs";
        options = [ "mode=0755" ];
        neededForBoot = true;
      };
    })
  ];
}
