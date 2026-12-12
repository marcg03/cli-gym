# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
autoreconf -fi >/dev/null 2>&1
rm -rf autom4te.cache
./configure >/dev/null && make >/dev/null
