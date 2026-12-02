# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
nix registry add nixpkgs github:NixOS/nixpkgs/nixos-25.11
nix registry add tools github:example/tools
nix registry add old-project github:example/old-project
