#!/usr/bin/env bash
[ -f proj/.envrc ] || { echo "failed: proj/.envrc does not exist"; exit 1; }
if ! got=$(direnv exec proj sh -c 'echo $RESTIC_REPOSITORY' 2>&1); then
  echo "failed: direnv won't load proj/.envrc yet:"; echo "$got" | sed 's/^/  /'; exit 1
fi
got=$(echo "$got" | grep -v '^direnv:' | tail -n 1)
[ "$got" = "/mnt/restic-data-backup/lenovo-loq" ] && { echo "right"; exit 0; }
echo "failed: RESTIC_REPOSITORY is not right inside proj/ yet"
echo "  expected: /mnt/restic-data-backup/lenovo-loq"
echo "  got:      $got"
exit 1
