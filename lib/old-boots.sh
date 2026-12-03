#!/usr/bin/env bash
# Writes earlier boots into the journal, for the drills about previous boots.
# Reads a spec on stdin:
#   boot DAYS_AGO            starts a boot that many days before now
#   UNIT|PRIORITY|MESSAGE    one entry of that boot, a second after the last
# Usage: old-boots.sh < spec   (needs systemd-journal-remote, as root)
set -eu
mid=$(cat /etc/machine-id)
dir=/var/log/journal/$mid
mkdir -p "$dir"
now=$(date +%s)
n=0 t=0 mono=0 boot=
while IFS= read -r line; do
  case $line in
    ''|'#'*) continue ;;
    'boot '*)
      n=$((n + 1))
      boot=$(printf 'gym-old-boot-%s' "$n" | md5sum | cut -c1-32)
      t=$(( (now - ${line#boot } * 86400) * 1000000 ))
      mono=1000000
      continue ;;
  esac
  IFS='|' read -r unit prio msg <<< "$line"
  t=$((t + 1000000)); mono=$((mono + 1000000))
  if [ "${unit%.service}" != "$unit" ]; then comm=${unit%.service}; else comm=$unit; fi
  printf '%s\n' "__REALTIME_TIMESTAMP=$t" "__MONOTONIC_TIMESTAMP=$mono" "_BOOT_ID=$boot" \
    "_MACHINE_ID=$mid" "_HOSTNAME=$(cat /proc/sys/kernel/hostname)" "PRIORITY=$prio" "SYSLOG_IDENTIFIER=$comm" \
    "_COMM=$comm" "_PID=$((100 + mono / 1000000))" "MESSAGE=$msg"
  [ "$unit" = kernel ] && printf '%s\n' "_TRANSPORT=kernel"
  [ "$unit" != kernel ] && [ "$unit" != "$comm" ] && printf '%s\n' "_SYSTEMD_UNIT=$unit"
  echo
done | "${JOURNAL_REMOTE:-/run/current-system/sw/lib/systemd/systemd-journal-remote}" -o "$dir/old-boots.journal" - 2>/dev/null
