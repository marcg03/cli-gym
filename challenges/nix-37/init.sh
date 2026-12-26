# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
sed "s|@HELPERS@|$PWD/helpers|" app/flake.nix.in > app/flake.nix && rm app/flake.nix.in
g() { git -C helpers -c user.name=gym -c user.email=gym@example.org -c init.defaultBranch=main "$@"; }
g init -q && g add . && g commit -qm 'Double a number'
nix flake lock ./app
echo 'x: x + x' > helpers/double.nix && g commit -qam 'Double by adding'
