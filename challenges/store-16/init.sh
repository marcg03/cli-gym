# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
nix-build pkgs.nix -A app >/dev/null
# Change zlib on disk behind Nix's back (in the self-test the store lives under $TMPDIR).
f=${GYM_NIX_ROOT:-${TMPDIR:-/tmp}/nix-root}$(nix path-info -f pkgs.nix zlib)
chmod u+w "$f" && echo 'patched by hand' >> "$f" && chmod u-w "$f"
