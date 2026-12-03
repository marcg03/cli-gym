# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
sed "s|@ROOT@|$PWD|" app/flake.nix.in > app/flake.nix
rm app/flake.nix.in
nix flake lock ./app
