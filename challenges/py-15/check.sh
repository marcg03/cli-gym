#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f handlers.py ] || fail "handlers.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
words = open('words.txt').read().split()
handlers = [lambda w=w: print(w) for w in words]
for h in handlers:
    h()
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 handlers.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp handlers.py "$t/"
run "handlers.py does not print the right output"
cat > "$t/words.txt" <<'DATA'
one two
DATA
run "handlers.py is right only for this words.txt: it must work for any input like it"
echo right
