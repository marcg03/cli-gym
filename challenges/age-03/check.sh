#!/usr/bin/env bash
# The owner of recipient.txt (whose secret key is identity.txt in the drill
# folder) must be able to decrypt wifi.txt.age back to wifi.txt.
[ -f wifi.txt.age ] || { echo "failed: wifi.txt.age does not exist yet"; exit 1; }
err=$(mktemp); trap 'rm -f "$err"' EXIT
if ! plain=$(age -d -i "$CHALLENGE/identity.txt" wifi.txt.age 2>"$err"); then
  echo "failed: the owner of recipient.txt can't decrypt wifi.txt.age:"; sed 's/^/  /' "$err"; exit 1
fi
[ "$plain" = "$(cat "$CHALLENGE/start/wifi.txt")" ] || { echo "failed: it decrypts, but not to wifi.txt"; exit 1; }
echo "right"
