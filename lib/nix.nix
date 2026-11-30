# Nix for the Nix drills, set up to work offline inside the sandbox: flakes on,
# <nixpkgs> pointing at the gym's own nixpkgs, and a throwaway store under /tmp
# (the real /nix/store is read-only there). Add it with tools = p: [ (import ../../lib/nix.nix p) ].
pkgs:
let
  wrap = name: pkgs.writeShellScriptBin name ''
    export NIX_PATH=''${NIX_PATH:-nixpkgs=${pkgs.path}}
    export NIX_CONFIG="experimental-features = nix-command flakes
    store = local?root=''${TMPDIR:-/tmp}/nix-root
    build-users-group =
    warn-dirty = false
    ''${NIX_CONFIG:-}"
    exec ${pkgs.nix}/bin/${name} "$@"
  '';
in
pkgs.symlinkJoin {
  name = "gym-nix";
  paths = map wrap [ "nix" "nix-instantiate" ];
}
