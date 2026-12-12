#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f total.py ] || fail "total.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
import csv
with open('orders.csv', newline='') as f:
    print(round(sum(float(r['amount']) for r in csv.DictReader(f)), 2))
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 total.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp total.py "$t/"
run "total.py does not print the right output"
cat > "$t/orders.csv" <<'DATA'
customer,id,amount,note
"Lee, Sam",9,1.10,"a, b"
Dee,8,2.20,x
DATA
run "total.py is right only for this orders.csv: it must work for any input like it"
echo right
