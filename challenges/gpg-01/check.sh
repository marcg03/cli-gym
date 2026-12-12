#!/usr/bin/env bash
uids=$(gpg --batch --with-colons -K 2>/dev/null | awk -F: '$1 == "uid" { print $10 }')
if ! grep -qx 'Marc <marc@example.org>' <<< "$uids"; then
  echo "failed: no secret key for Marc <marc@example.org> yet"
  [ -n "$uids" ] && echo "  found: $uids"
  exit 1
fi
echo "right"
