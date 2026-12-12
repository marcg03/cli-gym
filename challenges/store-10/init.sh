# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
mkdir old
nix-build pkgs.nix -A app >/dev/null
nix-build pkgs.nix -A old-tool -o old/result >/dev/null
nix-build pkgs.nix -A scratch -A editor --no-out-link >/dev/null
