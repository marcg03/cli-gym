# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
for g in 1 2 3 4; do
  nix-env -p system --set "$(nix-build pkgs.nix -A gen$g --no-out-link)" >/dev/null
done

  touch -h -d '40 days ago' system-1-link
  touch -h -d '30 days ago' system-2-link
  touch -h -d '20 days ago' system-3-link
  touch -h -d '2 days ago' system-4-link
chmod +x clean.sh
