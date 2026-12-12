# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# Two packages with the same 300 KiB file, each kept alive by a GC root.
mkdir src roots
head -c 307200 /dev/zero | tr '\0' f > src/fonts-a
cp src/fonts-a src/fonts-b
for f in fonts-a fonts-b; do
  nix-store --add-root roots/$f -r "$(nix-store --add src/$f)" >/dev/null
done
rm -r src
