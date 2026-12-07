# Nix for the Nix drills, set up to work offline inside the sandbox: flakes on,
# <nixpkgs> pointing at the gym's own nixpkgs, and a throwaway store under /tmp
# (the real /nix/store is read-only there), with no substituters and no global
# flake registry to wait for. In the gym, a challenge with this tool gets a
# writable /nix/store of its own (gymNixStore, read by lib/default.nix and
# sandbox.nix), so the store is the real /nix/store there. Elsewhere, such as in
# the self-tests, the store lives under $TMPDIR/nix-root and builds run in Nix's
# build sandbox. Add it with tools = p: [ (import ../../lib/nix.nix p) ].
pkgs:
let
  # Static, so they work inside any sandbox: toy packages build with /bin/bash
  # (the builder nix develop needs) and /bin/busybox (mkdir, chmod...).
  buildBin = {
    "/bin/bash" = "${pkgs.pkgsStatic.bash}/bin/bash";
    "/bin/busybox" = "${pkgs.pkgsStatic.busybox}/bin/busybox";
  };
  conf = pkgs.writeTextDir "nix.conf" ''
    experimental-features = nix-command flakes
    build-users-group =
    require-drop-supplementary-groups = false
    substituters =
    auto-optimise-store = false
    flake-registry =
    warn-dirty = false
  '';
  wrap = name: pkgs.writeShellScriptBin name ''
    export XDG_CACHE_HOME=''${XDG_CACHE_HOME:-''${TMPDIR:-/tmp}/cache}
    export NIX_PATH=''${NIX_PATH:-nixpkgs=${pkgs.path}}
    if [ -n "''${GYM_NIX_STORE:-}" ]; then
      store="store = $GYM_NIX_STORE
    sandbox = false"
    else
      store="store = local?root=''${TMPDIR:-/tmp}/nix-root
    extra-sandbox-paths = ${toString (pkgs.lib.mapAttrsToList (k: v: "${k}=${v}") buildBin)}"
    fi
    # The gym's settings are the system nix.conf, so your ~/.config/nix/nix.conf
    # comes after them and wins (extra-substituters adds to them, and so on).
    export NIX_CONF_DIR=${conf}
    # Nix turns substitution off when it thinks it is offline (no network in the
    # self-tests, sometimes in the gym), which would ignore a flake's nixConfig.
    export NIX_CONFIG="$store
    substitute = true
    ''${NIX_CONFIG:-}"
    # No network in the gym, and Nix would say so on every flake command.
    exec ${pkgs.nix}/bin/${name} "$@" 2> >(grep -v -e "you don't have Internet access" -e "error (ignored): cannot find flake 'flake:nixpkgs'" >&2)
  '';
in
pkgs.symlinkJoin {
  name = "gym-nix";
  paths = map wrap [ "nix" "nix-instantiate" "nix-build" "nix-shell" "nix-store" "nix-env" "nix-collect-garbage" ];
  # sandbox.nix puts buildBin at the same places in the gym.
  passthru = { gymNixStore = true; inherit buildBin; };
}
