# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
nix-build pkgs.nix -A app >/dev/null
k=$(mktemp)
nix key generate-secret --key-name gym-cache-1 > "$k"
nix key convert-secret-to-public < "$k" > cache.pub
nix store sign -k "$k" -r ./result
rm "$k"
nix copy --to "file://$PWD/cache" ./result
rm result
nix-collect-garbage >/dev/null
