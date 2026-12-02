#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
# Compares the message text only, so dmesg (any time format) and journalctl -k
# output both pass.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
strip() { sed -E 's/^\[[^]]*\] //; s/^[A-Z][a-z]{2} [ 0-9]{2} [0-9:]{8} [^ ]+ kernel: //'; }
want=$(dmesg --level=emerg,alert,crit,err,warn | strip)
got=$(strip < out.txt)
[ "$got" = "$want" ] && { echo right; exit 0; }
echo "failed: out.txt doesn't hold the same messages"
diff <(echo "$want") <(echo "$got") | head -n 6
exit 1
