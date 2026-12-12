#!/usr/bin/env bash
[ -f proj/.envrc ] || { echo "failed: proj/.envrc does not exist"; exit 1; }
if ! got=$(direnv exec proj sh -c 'echo $XANDIKOS_ADDRESS:$XANDIKOS_PORT' 2>&1); then
  echo "failed: direnv won't load proj/.envrc yet:"; echo "$got" | sed 's/^/  /'; exit 1
fi
got=$(echo "$got" | grep -v '^direnv:' | tail -n 1)
[ "$got" = "0.0.0.0:8080" ] && { echo "right"; exit 0; }
echo "failed: the variables of proj/.env are not set inside proj/ yet"
echo "  expected: 0.0.0.0:8080"
echo "  got:      $got"
exit 1
