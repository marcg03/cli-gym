# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# Fill the cache from the released recipe (libpng was changed since).
sed 's/kib = 31;/kib = 30;/' pkgs.nix > released.nix
nix-build released.nix -A app >/dev/null
k=$(mktemp)
nix key generate-secret --key-name gym-cache-1 > "$k"
nix store sign -k "$k" -r ./result
mkdir -p .config/nix
echo "extra-substituters = file://$PWD/cache" > .config/nix/nix.conf
echo "extra-trusted-public-keys = $(nix key convert-secret-to-public < "$k")" >> .config/nix/nix.conf
rm "$k"
nix copy --to "file://$PWD/cache" ./result
rm result released.nix
nix-collect-garbage >/dev/null
