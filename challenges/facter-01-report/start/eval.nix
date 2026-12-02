# Run: nix-instantiate --eval --strict eval.nix
let c = (import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; }).config;
in
{
  platform = c.nixpkgs.hostPlatform.system;
  qemuGuest = c.hardware.facter.detected.virtualisation.qemu.enable;
}
