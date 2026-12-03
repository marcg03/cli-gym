# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
g() { git -c user.name=gym -c user.email=gym@localhost -c init.defaultBranch=main "$@"; }

  cd repo
  g init -q
  sed s/@V@/v1/ flake.nix.in > flake.nix
  g add flake.nix
  g commit -qm 'First release'
  g tag v1
  sed s/@V@/v2/ flake.nix.in > flake.nix
  g commit -qam 'Second release'
  rm flake.nix.in
