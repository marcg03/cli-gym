# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
for p in old/api old/site proj; do
  mkdir -p $p/.direnv
  s=$(nix-build pkgs.nix -A shell-$(basename $p) --no-out-link)
  nix-store --add-root $p/.direnv/flake-profile -r "$s" >/dev/null
  echo 'use flake' > $p/.envrc
done
nix-collect-garbage >/dev/null
