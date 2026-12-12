# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
for g in 1 2 3 4; do
  nix-env -p system --set "$(nix-build pkgs.nix -A gen$g --no-out-link)" >/dev/null
done
nix-collect-garbage >/dev/null
