#!/usr/bin/env bash
[ -f proj/.envrc ] || { echo "failed: proj/.envrc does not exist"; exit 1; }
if ! got=$(direnv exec proj sh -c 'echo $DEPLOY_HOST' 2>&1); then
  echo "failed: direnv won't load proj/.envrc yet:"; echo "$got" | sed 's/^/  /'; exit 1
fi
got=$(echo "$got" | grep -v '^direnv:' | tail -n 1)
[ "$got" = "vps.example.org" ] && { echo "right"; exit 0; }
echo "failed: DEPLOY_HOST is not set by proj/.envrc"
echo "  expected: vps.example.org"
echo "  got:      $got"
exit 1
