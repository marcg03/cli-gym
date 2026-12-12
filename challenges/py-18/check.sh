#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f count.py ] || fail "count.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
import subprocess
r = subprocess.run(['ls', '-1', 'data'], capture_output=True, text=True, check=True)
print(len(r.stdout.split()))
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 count.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp count.py "$t/"
run "count.py does not print the right output"
cat > "$t/data/a" <<'DATA'
b
DATA
run "count.py is right only for this data/a: it must work for any input like it"
grep -q "shell=True" count.py && fail "do it without a shell"
grep -q subprocess count.py || fail "use subprocess"
echo right
