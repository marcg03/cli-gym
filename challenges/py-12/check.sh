#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f greet.py ] || fail "greet.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
import argparse
p = argparse.ArgumentParser()
p.add_argument('--name', default='world')
p.add_argument('--times', type=int, default=1)
a = p.parse_args()
for _ in range(a.times):
    print(f'hello, {a.name}')
REF
run() {
  want=$(cd "$t" && python3 ref.py $(cat args.txt) 2>&1)
  got=$(cd "$t" && python3 greet.py $(cat args.txt) 2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp greet.py "$t/"
run "greet.py does not print the right output"
cat > "$t/args.txt" <<'DATA'
--times 3
DATA
run "greet.py is right only for this args.txt: it must work for any input like it"
echo right
