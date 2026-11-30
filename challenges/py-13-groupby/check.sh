#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f by_region.py ] || fail "by_region.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
from itertools import groupby
rows = sorted(l.split() for l in open('sales.txt') if l.strip())
for region, group in groupby(rows, key=lambda r: r[0]):
    print(region, sum(int(r[1]) for r in group))
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 by_region.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp by_region.py "$t/"
run "by_region.py does not print the right output"
cat > "$t/sales.txt" <<'DATA'
b 1
a 2
b 3
a 4
DATA
run "by_region.py is right only for this sales.txt: it must work for any input like it"
grep -q groupby by_region.py || fail "use itertools.groupby"
echo right
