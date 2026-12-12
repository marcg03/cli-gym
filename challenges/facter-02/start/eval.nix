# Run: nix-instantiate --eval --strict eval.nix
let c = (import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; }).config;
in
{
  dhcpPerInterface = builtins.mapAttrs (name: i: i.useDHCP) c.networking.interfaces;
  qemuGuest = c.hardware.facter.detected.virtualisation.qemu.enable;
}
