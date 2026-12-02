# Nix for the Nix drills, set up to work offline inside the sandbox: flakes on,
# <nixpkgs> pointing at the gym's own nixpkgs, and a throwaway store under /tmp
# (the real /nix/store is read-only there). Builds work in that store too: they
# run in Nix's own build sandbox, with no substituters and no global flake
# registry to wait for. That build sandbox needs namespaces inside the gym's, so
# a challenge with this tool gets the capabilities for it (needsCaps, read by
# lib/default.nix). Add it with tools = p: [ (import ../../lib/nix.nix p) ].
pkgs:
let
  wrap = name: pkgs.writeShellScriptBin name ''
    export XDG_CACHE_HOME=''${XDG_CACHE_HOME:-''${TMPDIR:-/tmp}/cache}
    export NIX_PATH=''${NIX_PATH:-nixpkgs=${pkgs.path}}
    export NIX_CONFIG="experimental-features = nix-command flakes
    store = local?root=''${TMPDIR:-/tmp}/nix-root
    build-users-group =
    require-drop-supplementary-groups = false
    substituters =
    auto-optimise-store = false
    flake-registry =
    warn-dirty = false
    ''${NIX_CONFIG:-}"
    # No network in the gym, and Nix would say so on every flake command.
    exec ${pkgs.nix}/bin/${name} "$@" 2> >(grep -v "you don't have Internet access" >&2)
  '';
in
pkgs.symlinkJoin {
  name = "gym-nix";
  paths = map wrap [ "nix" "nix-instantiate" "nix-build" "nix-store" "nix-env" "nix-collect-garbage" ];
  passthru.needsCaps = true;
}
