# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# nix-direnv, loaded the way home-manager's programs.direnv.nix-direnv does.
mkdir -p .config/direnv/lib
echo "source $(readlink -f "$(dirname "$(command -v direnv)")/../share/nix-direnv/direnvrc")" \
  > .config/direnv/lib/hm-nix-direnv.sh
sed -i "s|@ROOT@|$PWD|" site/flake.nix
nix flake lock ./site
nix registry add toolkit "path:$PWD/toolkit-2"
