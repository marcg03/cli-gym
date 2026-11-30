#!/usr/bin/env bash
# The check shared by the sops drills. The drill folder lists, in a file named
# encrypted, the files that must end up encrypted with sops, and holds in keys/
# the age key of every host that must be able to decrypt them (keys/<host>.txt).
# Each file must be encrypted, and decrypt with every host's key to the same
# content as after solution.sh on a fresh copy of start/. Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -r --no-preserve=mode "$CHALLENGE/start/." "$work/"
(cd "$work" && HOME="$work" bash "$CHALLENGE/solution.sh" >/dev/null 2>&1) || { echo "the reference solution failed"; exit 2; }
mkdir "$work/.home"
# Decrypt file $2 with only the key file $1: an empty HOME, so your own keys don't count.
decrypt() { HOME="$work/.home" SOPS_AGE_KEY_FILE="$1" sops -d "$2" 2>&1; }

status=0
while IFS= read -r f; do
  if [ ! -f "$f" ]; then echo "failed: $f does not exist yet"; status=1; continue; fi
  if ! sops filestatus "$f" 2>/dev/null | grep -q '"encrypted":true'; then
    echo "failed: $f is not encrypted with sops"; status=1; continue
  fi
  first=$(ls "$CHALLENGE"/keys/*.txt | head -n 1)
  want=$(decrypt "$first" "$work/$f") || { echo "the reference solution does not decrypt: $want"; exit 2; }
  for k in "$CHALLENGE"/keys/*.txt; do
    host=$(basename "$k" .txt)
    if ! got=$(decrypt "$k" "$f"); then
      echo "failed: $host can't decrypt $f"; status=1
    elif [ "$got" != "$want" ]; then
      echo "failed: $f decrypts for $host, but not to the right content yet"
      diff <(echo "$want") <(echo "$got") | sed -n '2,6p' | sed 's/^/  /'; status=1
    fi
  done
done < "$CHALLENGE/encrypted"
[ "$status" = 0 ] && echo "right"
exit "$status"
