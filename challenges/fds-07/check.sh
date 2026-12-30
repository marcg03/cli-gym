#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

compare() { # folder
  while read -r id; do
    [ -f "$1/$id" ] || fail "$2 does not make out/$id"
    git -C site cat-file blob "$id" | cmp -s - "$1/$id" ||
      fail "$2: out/$id is $(stat -c %s "$1/$id") bytes, not the file's $(git -C site cat-file -s "$id"), or its bytes differ"
  done < ids.txt
  [ "$(ls -A "$1" | wc -l)" = "$(wc -l < ids.txt)" ] || fail "$2 makes other files in out"
}
[ -d out ] || fail "out does not exist yet"
compare out "your run"
# Again in an empty folder, where only the stream can tell what the files hold.
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cp split.sh "$work/"
git -C site cat-file --batch < ids.txt | (cd "$work" && timeout 20 ./split.sh > /dev/null 2>&1)
compare "$work/out" "split.sh"
echo right
