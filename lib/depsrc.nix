# For the drills about reading the source of a dependency: Nix as in nix.nix,
# plus two small versions of nixpkgs already in the store. Both are flakes that
# add two toy libraries (tinyfx, chime) to the gym's real nixpkgs, so
# mkDerivation, srcOnly, overlays and meta.position are the real ones, offline.
#   gym-nixpkgs pinned   the one the project's flake.lock pins (tinyfx 1.4)
#   gym-nixpkgs latest   the one the registry's nixpkgs points to (tinyfx 1.6)
# Add it with tools = p: (import ../../lib/depsrc.nix p);
pkgs:
let
  # The gym's nixpkgs as the store path it already is. Interpolating pkgs.path
  # would copy it to a second path.
  path = toString pkgs.path;
  nixpkgs = builtins.appendContext path { ${path} = { path = true; }; };
  # Using a flake whose inputs aren't locked makes Nix write its flake.lock, which
  # fails for one in the store, so the lock file is made here.
  make = version: pkgs.runCommand "toy-nixpkgs-${version}" { nativeBuildInputs = [ pkgs.nix ]; } ''
    cp -r ${./depsrc/nixpkgs} $out
    chmod -R u+w $out
    substituteInPlace $out/flake.nix $out/default.nix --replace-fail @NIXPKGS@ ${nixpkgs}
    substituteInPlace $out/pkgs/by-name/ti/tinyfx/package.nix --replace-fail @VERSION@ ${version}
    hash=$(nix --extra-experimental-features nix-command hash path ${nixpkgs})
    cat > $out/flake.lock <<EOF
    {
      "nodes": {
        "root": { "inputs": { "upstream": "upstream" } },
        "upstream": {
          "locked": { "lastModified": 1, "narHash": "$hash", "path": "${nixpkgs}", "type": "path" },
          "original": { "path": "${nixpkgs}", "type": "path" }
        }
      },
      "root": "root",
      "version": 7
    }
    EOF
  '';
  pinned = make "1.4";
  latest = make "1.6";
in
[
  ((import ./nix.nix pkgs).withStore [ pkgs.stdenv pkgs.stdenvNoCC nixpkgs ])
  # Adds it to the store the way a fetched flake gets there: named source, with a
  # path made from its content. Nix gives out paths inside a flake (patches,
  # meta.position) under that store path, so it has to exist.
  # In the self-tests, the store is in another folder (see nix.nix).
  (pkgs.writeShellScriptBin "gym-nixpkgs" ''
    case $1 in
      pinned) dir=${pinned} ;;
      latest) dir=${latest} ;;
    esac
    root=''${GYM_NIX_ROOT:-''${TMPDIR:-/tmp}/nix-root}
    echo "''${root%/}$(nix store add --name source "$dir")"
  '')
]
