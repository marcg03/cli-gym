{
  description = "cli-gym: a LeetCode for the Linux command line, built on Nix and microVMs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    # Linux only: challenges are NixOS VMs.
    systems.url = "github:nix-systems/default-linux";
    microvm = {
      url = "git+https://github.com/microvm-nix/microvm.nix?shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
      # spectrum is only for microvm.nix's graphics support; never fetch it.
      inputs.spectrum.follows = "";
    };
  };

  outputs = { self, nixpkgs, microvm, systems, ... }:
    let
      forAllSystems = f: nixpkgs.lib.genAttrs (import systems) (system:
        f (import ./lib {
          inherit (nixpkgs) lib;
          inherit nixpkgs microvm;
          pkgs = nixpkgs.legacyPackages.${system};
          challengeDir = ./challenges;
          src = self.outPath;
          # the commit the Anki deck is built from, shown in Anki
          build = {
            rev = self.shortRev or self.dirtyShortRev or "unknown";
            date = with builtins; let d = self.lastModifiedDate or "";
              in if d == "" then "" else "${substring 0 4 d}-${substring 4 2 d}-${substring 6 2 d}";
          };
        }));
    in
    {
      # <id>: the sandbox, or the VM if the challenge has a machine. <id>-vm: always the VM.
      # infra: what most challenges share, kept from GC by the dev shell (see README).
      packages = forAllSystems (gym:
        gym.players // nixpkgs.lib.mapAttrs' (id: vm: nixpkgs.lib.nameValuePair "${id}-vm" vm) gym.vms
        // { anki-deck = gym.ankiDeck; inherit (gym) infra; });
      checks = forAllSystems (gym: gym.tests);
      devShells = forAllSystems (gym: { default = gym.shell; });
    };
}
