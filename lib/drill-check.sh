#!/usr/bin/env bash
# The check shared by the drills. It runs the drill's solution.sh on a fresh copy
# of its start/ folder, then compares every file there with the file of the same
# name in /root. With a file named unordered in the drill, line order doesn't count.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -r --no-preserve=mode "$CHALLENGE/start/." "$work/"
(cd "$work" && bash "$CHALLENGE/solution.sh") || { echo "the reference solution failed"; exit 2; }

status=0
while IFS= read -r f; do
  if [ ! -f "/root/$f" ]; then
    echo "failed: /root/$f does not exist yet"
    status=1
  elif [ -e "$CHALLENGE/unordered" ] && cmp -s <(sort "$work/$f") <(sort "/root/$f"); then
    :
  elif ! cmp -s "$work/$f" "/root/$f"; then
    echo "failed: /root/$f is not right yet"
    diff "$work/$f" "/root/$f" | grep '^[<>]' | head -n 12 | sed 's/^</  expected:/; s/^>/  got:     /'
    status=1
  fi
done < <(cd "$work" && find . -type f -printf '%P\n' | sort)
[ "$status" = 0 ] && echo "right"
exit "$status"
