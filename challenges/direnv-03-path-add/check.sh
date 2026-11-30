#!/usr/bin/env bash
[ -f proj/.envrc ] || { echo "failed: proj/.envrc does not exist"; exit 1; }
if ! got=$(direnv exec proj sh -c 'command -v deploy' 2>&1); then
  echo "failed: direnv won't load proj/.envrc yet:"; echo "$got" | sed 's/^/  /'; exit 1
fi
got=$(echo "$got" | sed "s|^$PWD|/root|" | grep -v '^direnv:' | tail -n 1)
[ "$got" = "/root/proj/scripts/deploy" ] && { echo "right"; exit 0; }
echo "failed: deploy is not found on PATH from proj/scripts yet"
echo "  expected: /root/proj/scripts/deploy"
echo "  got:      $got"
exit 1
