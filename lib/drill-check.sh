#!/usr/bin/env bash
# The check shared by the drills. It runs the drill's solution.sh on a fresh copy
# of its start/ folder (if it has one), after its init.sh (if it has one), or takes
# the drill's want/ folder of expected files, then compares every file there with
# the file of the same name in the current folder (/root when you play). A file of
# start/ that is missing there must be gone too. With a file named unordered in the
# drill, line order doesn't count. With a file named plain, color codes (ANSI SGR
# escapes) in your files are ignored. Files inside .git folders are not compared.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
if [ -d "$CHALLENGE/want" ]; then
  # Key drills have no solution.sh to run: want/ holds the expected files.
  cp -r --no-preserve=mode "$CHALLENGE/want/." "$work/"
else
  [ -d "$CHALLENGE/start" ] && cp -r "$CHALLENGE/start/." "$work/" && chmod -R u+w "$work"
  [ -f "$CHALLENGE/init.sh" ] && (cd "$work" && HOME="$work" bash "$CHALLENGE/init.sh" >/dev/null 2>&1)
  (cd "$work" && HOME="$work" bash "$CHALLENGE/solution.sh" >/dev/null 2>&1) || { echo "the reference solution failed"; exit 2; }
fi

# Print the first line where the expected file $1 and the player's file $2 differ.
first_difference() {
  awk -v got="$2" '
    { n = NR; if ((getline g < got) <= 0) g = "(the file ends here)"
      if ($0 != g) { e = $0; found = 1; exit } }
    END { if (!found) { n++; e = "(the file ends here)"; if ((getline g < got) <= 0) exit }
          printf "  line %d\n  expected: %s\n  got:      %s\n", n, e, g }' "$1"
}
# The player's file as compared: color codes dropped when the drill has a plain file.
mine() { if [ -e "$CHALLENGE/plain" ]; then sed 's/\x1b\[[0-9;]*m//g' "$1"; else cat "$1"; fi; }
status=0
while IFS= read -r f; do
  if [ ! -f "$f" ]; then
    echo "failed: $f does not exist yet"; status=1
  elif [ -e "$CHALLENGE/unordered" ]; then
    if ! cmp -s <(sort "$work/$f") <(mine "$f" | sort); then
      echo "failed: $f is not right yet (any line order is fine; compared sorted)"
      first_difference <(sort "$work/$f") <(mine "$f" | sort); status=1
    fi
  elif ! cmp -s "$work/$f" <(mine "$f"); then
    echo "failed: $f is not right yet"
    first_difference "$work/$f" <(mine "$f"); status=1
  fi
done < <(cd "$work" && find . -name .git -prune -o -type f -printf '%P\n' | sort)
while IFS= read -r f; do
  if [ ! -e "$work/$f" ] && [ -e "$f" ]; then
    echo "failed: $f should be gone"; status=1
  fi
done < <([ -d "$CHALLENGE/start" ] && cd "$CHALLENGE/start" && find . -type f -printf '%P\n' | sort)
# Files you made that the answer doesn't, such as a stray > inside [ ], are worth a look.
while IFS= read -r f; do
  [ -e "$work/$f" ] || echo "note: you also made $f, which the answer doesn't"
done < <(find . -type f ! -path '*/.*' -printf '%P\n' | sort)
[ "$status" = 0 ] && echo "right"
exit "$status"
