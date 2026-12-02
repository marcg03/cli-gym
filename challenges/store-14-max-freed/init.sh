# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
nix-build pkgs.nix -A app >/dev/null
for i in 1 2 3 4 5 6; do nix-build pkgs.nix -A cache-$i --no-out-link >/dev/null; done
