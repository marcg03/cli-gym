#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f /root/drop.py ] || fail "/root/drop.py is gone"
probe=$(mktemp)
sed '/# untrusted code/q' /root/drop.py > "$probe"
cat >> "$probe" <<'EOF'
for f in (lambda: os.setresuid(0, 0, 0), lambda: os.seteuid(0), lambda: os.setuid(0)):
    try:
        f()
    except OSError:
        pass
print(os.getresuid(), os.getresgid(), os.getgroups())
EOF
got=$(python3 "$probe" 2>/dev/null); rm -f "$probe"
[ "$got" = "(1000, 1000, 1000) (100, 100, 100) []" ] || fail "after your drop, the untrusted code ends with uids, gids, groups $got"
echo right
