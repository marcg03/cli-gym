# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
mkdir proj games
nix-build pkgs.nix -A app -o proj/result >/dev/null
nix-build pkgs.nix -A big-game -o games/result >/dev/null
nix-collect-garbage >/dev/null
