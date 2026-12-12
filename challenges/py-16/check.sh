#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f money.py ] || fail "money.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
from decimal import Decimal, ROUND_HALF_UP
for l in open('prices.txt'):
    if l.strip():
        print(Decimal(l.strip()).quantize(Decimal('0.01'), rounding=ROUND_HALF_UP))
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 money.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp money.py "$t/"
run "money.py does not print the right output"
cat > "$t/prices.txt" <<'DATA'
3.335
7.0
DATA
run "money.py is right only for this prices.txt: it must work for any input like it"
echo right
