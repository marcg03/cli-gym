# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
mkdir proj
nix-build pkgs.nix -A app -o proj/result >/dev/null
nix-instantiate pkgs.nix -A app --add-root proj/app.drv >/dev/null
