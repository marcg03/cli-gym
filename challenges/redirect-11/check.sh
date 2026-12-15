#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(printf 'web1: ok\nweb2: ok\ndb1: ok\ncache1: ok')
grep -q '^while read' scan.sh || fail "scan.sh no longer uses a while read loop"
grep -qx '  ./check-host "$host"' scan.sh || fail "the loop body changed"
# check-host must still get the script's stdin: feed scan.sh a pipe and see that
# check-host drains it (a real ssh would pass it on).
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cp --no-preserve=mode scan.sh check-host hosts.txt "$work/" && chmod +x "$work/scan.sh" "$work/check-host"
got=$(cd "$work" && ./scan.sh </dev/null 2>&1)
[ "$got" = "$want" ] || fail "./scan.sh does not check all four hosts, in order"
sed -i 's|cat > /dev/null|cat >> stdin.seen|' "$work/check-host"
(cd "$work" && echo from-script | ./scan.sh >/dev/null 2>&1)
grep -q from-script "$work/stdin.seen" 2>/dev/null || fail "check-host no longer gets the script's standard input"
[ "$(cat report.txt 2>/dev/null)" = "$want" ] || fail "report.txt does not hold the output of ./scan.sh"
echo right
