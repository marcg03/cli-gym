#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f top.py ] || fail "top.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
from collections import Counter
words = open('text.txt').read().lower().split()
for w, n in Counter(words).most_common(3):
    print(w, n)
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 top.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp top.py "$t/"
run "top.py does not print the right output"
cat > "$t/text.txt" <<'DATA'
a b b c c c d d d d
DATA
run "top.py is right only for this text.txt: it must work for any input like it"
echo right
