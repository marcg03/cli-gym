#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -x list.sh ] || fail "list.sh is missing or not executable"
for img in laptop:nvme server:megaraid_sas; do
  want=$(printf '%s\n' . bin bin/busybox init lib lib/modules "lib/modules/${img#*:}.ko")
  # No file may be written (a write to one fails); pipes and /dev/null still work.
  got=$(cat "${img%:*}.img" | (ulimit -f 0; timeout 20 ./list.sh 2>/dev/null))
  [ "$got" = "$want" ] || [ "$(cat "${img%:*}.img" | timeout 20 ./list.sh 2>/dev/null)" != "$want" ] ||
    fail "list.sh prints the right paths, but only by writing a file on the way"
  [ "$got" = "$want" ] || { echo "expected:"; echo "$want"; echo "got:"; printf '%s\n' "$got" | tr -d '\0' | head -n 20
    fail "cat ${img%:*}.img | ./list.sh does not print the second archive's paths"; }
done
echo right
