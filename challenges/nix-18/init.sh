# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
mkdir -p .config/nix
printf 'max-jobs = 3\ncores = 2\n!include build-box.conf\n' > .config/nix/nix.conf
printf '# The build box has more cores.\nmax-jobs = 6\n' > .config/nix/build-box.conf
