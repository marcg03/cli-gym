# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
sed "s|@HELPERS@|$PWD/helpers|" flake.nix.in > flake.nix && rm flake.nix.in
g() { git -C helpers -c user.name=gym -c user.email=gym@example.org "$@"; }
git -C helpers init -q && g add flake.nix && g commit -qm 'double'
nix flake lock >/dev/null
echo '# triple next' >> helpers/flake.nix && g commit -qam 'note'
