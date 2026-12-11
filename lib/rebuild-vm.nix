# A rebuild drill's VM (a challenge with `rebuild`): NixOS in the microVM with Nix,
# a writable store and /etc/nixos/configuration.nix, so that `nixos-rebuild`
# really rebuilds and activates the running system. There is no network, so:
#
# - The VM evaluates exactly what the host evaluated to build it: <nixos-config>
#   is /etc/nixos/gym-entry.nix, which imports this file with the same store
#   paths, then your configuration.nix. Unchanged, a rebuild builds nothing.
# - The systems the drill expects (rebuild.prebuilt: the solution's config) and
#   its older generations (rebuild.generations) are built on the host. The runner
#   hands their closure to the VM through qemu's fw_cfg, outside the system
#   itself, and gym-rebuild-setup registers them and fills the system profile.
#   A config that evaluates to an expected system needs no build; one that
#   differs only in small files can still be built with stdenvNoCC and perl.
{ id, src, nixpkgs, microvm, system ? "x86_64-linux" }:
let
  pkgs = import nixpkgs { inherit system; };
  inherit (pkgs) lib;
  gym = import "${src}/lib/default.nix" {
    inherit lib pkgs nixpkgs microvm src;
    challengeDir = "${src}/challenges";
  };
  c = import "${src}/challenges/${id}";

  entry = ''
    # What nixos-rebuild evaluates in the gym (NIX_PATH nixos-config): the gym's VM,
    # then your configuration.nix. It is not part of the drill.
    let
      src = builtins.storePath "${src}";
    in
    {
      imports = [
        (import "''${src}/lib/rebuild-vm.nix" {
          inherit src;
          id = "${id}";
          nixpkgs = builtins.storePath "${nixpkgs}";
          microvm = builtins.storePath "${microvm}";
          system = "${system}";
        }).module
        ./configuration.nix
      ];
    }
  '';

  module = { config, lib, ... }: {
    imports = [ "${microvm}/nixos-modules/microvm" ] ++ gym.vmModules id;
    nix.enable = lib.mkForce true;
    nix.nixPath = [ "nixpkgs=${nixpkgs}" "nixos-config=/etc/nixos/gym-entry.nix" ];
    nix.settings.substituters = lib.mkForce [ ];
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    environment.etc."nixos/gym-entry.nix".text = entry;
    # The store: the host's, read-only, under a tmpfs where builds go.
    microvm.writableStoreOverlay = "/nix/.rw-store";
    fileSystems."/nix/.rw-store" = {
      device = "tmpfs";
      fsType = "tmpfs";
      options = [ "mode=0755" ];
      neededForBoot = true;
    };
    boot.kernelModules = [ "qemu_fw_cfg" ];
    systemd.services.gym-rebuild-setup = {
      wantedBy = [ "multi-user.target" ];
      before = [ "getty.target" ];
      after = [ "nix-daemon.socket" ];
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      path = [ config.nix.package pkgs.coreutils ];
      script = ''
        info=/sys/firmware/qemu_fw_cfg/by_name/opt/gym/extra/raw
        for _ in $(seq 50); do [ -e $info ] && break; sleep 0.1; done
        { read -r reginfo; mapfile -t gens; } < $info
        nix-store --load-db < "$reginfo/registration"
        p=/nix/var/nix/profiles/system
        for g in "''${gens[@]}" "$(readlink -f /run/current-system)"; do
          nix-env -p $p --set "$g"
        done
      '';
    };
  };

  # The system for a configuration.nix, as nixos-rebuild in the VM builds it.
  evalWith = cfg: import "${nixpkgs}/nixos/lib/eval-config.nix" {
    inherit system;
    modules = [ { imports = [ module cfg ]; } ];
  };
  toplevel = cfg: (evalWith cfg).config.system.build.toplevel;

  r = c.rebuild;
  gens = map toplevel (r.generations or [ ]);
  extra = pkgs.writeText "gym-rebuild-extra" (lib.concatLines ([
    "${pkgs.closureInfo {
      rootPaths = map toplevel (r.prebuilt or [ ]) ++ gens ++ [ pkgs.stdenvNoCC pkgs.perl ];
    }}"
  ] ++ map toString gens));
in
rec {
  inherit module evalWith toplevel;
  start = toplevel "${src}/challenges/${id}/start/configuration.nix";
  running = import "${nixpkgs}/nixos/lib/eval-config.nix" {
    inherit system;
    modules = [
      { imports = [ module "${src}/challenges/${id}/start/configuration.nix" ]; }
      { microvm.qemu.extraArgs = [ "-fw_cfg" "name=opt/gym/extra,file=${extra}" ]; }
    ];
  };
  runner = running.config.microvm.declaredRunner;
}
