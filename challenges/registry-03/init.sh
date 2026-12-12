# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
cd tools
git init -q
git add flake.nix
git -c user.name=gym -c user.email=gym@example.org commit -qm 'tools 1.0'
cd ..
nix registry add tools "git+file://$PWD/tools"
