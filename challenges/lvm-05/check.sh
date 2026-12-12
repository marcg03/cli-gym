#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

vgs data >/dev/null 2>&1 || fail "no volume group named data (see vgs)"
for d in /dev/vda /dev/vdb; do
  [ "$(pvs --noheadings -o vg_name "$d" 2>/dev/null | tr -d ' ')" = data ] \
    || fail "$d is not a physical volume of data (see pvs)"
done
size=$(lvs --noheadings --units m --nosuffix -o lv_size data/web 2>/dev/null | tr -d ' ')
[ -n "$size" ] || fail "no logical volume web in data (see lvs)"
[ "${size%.*}" -ge 700 ] && [ "${size%.*}" -le 704 ] || fail "web is ${size} MiB, not 700"
[ -b /dev/data/web ] || fail "/dev/data/web does not exist: is web active?"
echo right
