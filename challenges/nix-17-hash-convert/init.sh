# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
printf 'gym\n' > data
nix hash convert --hash-algo sha256 --to nix32 "$(nix hash file data)" > old-hash.txt
rm data
