# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
k=$(mktemp)
nix key generate-secret --key-name gym-cache-1 > "$k"
sed "s|@CACHE@|$PWD/cache|; s|@KEY@|$(nix key convert-secret-to-public < "$k")|" site/flake.nix.in > site/flake.nix
rm site/flake.nix.in
nix build ./site#app >/dev/null
nix store sign -k "$k" -r ./result
rm "$k"
nix copy --to "file://$PWD/cache" ./result
rm result
nix-collect-garbage >/dev/null
