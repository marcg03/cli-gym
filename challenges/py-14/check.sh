#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f tags.py ] || fail "tags.py does not exist yet"
t=$(mktemp -d)
cat > "$t/ref.py" <<'REF'
def add_tag(tag, tags=None):
    if tags is None:
        tags = []
    tags.append(tag)
    return tags

for t in open('input.txt').read().split():
    print(add_tag(t))
REF
run() {
  want=$(cd "$t" && python3 ref.py  2>&1)
  got=$(cd "$t" && python3 tags.py  2>&1 | tail -n 20)
  [ "$got" = "$want" ] || fail "$1
--- expected
$want
--- got
$got"
}
cp -r --no-preserve=mode "$CHALLENGE/start/." "$t/"
cp tags.py "$t/"
run "tags.py does not print the right output"
cat > "$t/input.txt" <<'DATA'
x y z
DATA
run "tags.py is right only for this input.txt: it must work for any input like it"
echo right
