# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# A binary built for a usual Linux distribution.
nix-build build.nix >/dev/null
r=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}
mkdir -p src
cp "$r$(readlink result)/tool" src/tool
chmod 755 src/tool
rm result build.nix
