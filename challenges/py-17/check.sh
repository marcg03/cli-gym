#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f sizes.py ] || fail "sizes.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
from pathlib import Path
for p in sorted(Path('logs').rglob('*.log')):
    print(p, p.stat().st_size)
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 sizes.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp sizes.py "$t/"
run "sizes.py does not print the right output"
cat > "$t/logs/app.log" <<'DATA'
y
DATA
run "sizes.py is right only for this logs/app.log: it must work for any input like it"
echo right
