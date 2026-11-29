#!/usr/bin/env bash
# The check shared by the drills. It runs the drill's solution.sh on a fresh copy
# of its start/ folder, then compares every file there with the file of the same
# name in the current folder (/root when you play). A file of start/ that the solution
# deletes must be gone too. With a file named unordered in the drill, line order
# doesn't count.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -r --no-preserve=mode "$CHALLENGE/start/." "$work/"
(cd "$work" && bash "$CHALLENGE/solution.sh") || { echo "the reference solution failed"; exit 2; }

status=0
while IFS= read -r f; do
  if [ ! -f "$f" ]; then
    echo "failed: $f does not exist yet"
    status=1
  elif [ -e "$CHALLENGE/unordered" ] && cmp -s <(sort "$work/$f") <(sort "$f"); then
    :
  elif ! cmp -s "$work/$f" "$f"; then
    echo "failed: $f is not right yet"
    diff "$work/$f" "$f" | grep '^[<>]' | head -n 12 | sed 's/^</  expected:/; s/^>/  got:     /'
    status=1
  fi
done < <(cd "$work" && find . -type f -printf '%P\n' | sort)
while IFS= read -r f; do
  if [ ! -e "$work/$f" ] && [ -e "$f" ]; then
    echo "failed: $f should be gone"; status=1
  fi
done < <(cd "$CHALLENGE/start" && find . -type f -printf '%P\n' | sort)
[ "$status" = 0 ] && echo "right"
exit "$status"
