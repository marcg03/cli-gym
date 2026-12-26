#!/usr/bin/env bash
[ -f note.txt.age ] || { echo "failed: note.txt.age does not exist yet"; exit 1; }
if [ "$(head -n 1 note.txt.age)" != "-----BEGIN AGE ENCRYPTED FILE-----" ]; then
  echo "failed: note.txt.age is binary, not text"
  echo "  expected first line: -----BEGIN AGE ENCRYPTED FILE-----"; exit 1
fi
err=$(mktemp); trap 'rm -f "$err"' EXIT
plain=$(age -d -i "$CHALLENGE/identity.txt" note.txt.age 2>"$err") || { echo "failed: the owner of recipient.txt can't decrypt it: $(cat "$err")"; exit 1; }
[ "$plain" = "$(cat "$CHALLENGE/start/note.txt")" ] || { echo "failed: it decrypts, but not to note.txt"; exit 1; }
echo "right"
