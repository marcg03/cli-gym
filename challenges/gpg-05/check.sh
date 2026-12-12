#!/usr/bin/env bash
validity=$(gpg --batch --with-colons -k 03A00A327289CC4400F00B6019D4635ADC810F0F 2>/dev/null | awk -F: '$1 == "pub" { print $2 }')
case "$validity" in
  f|u) ;;
  *) echo "failed: Alin's key is not valid in your keyring yet (validity: ${validity:-none}, want f)"; exit 1 ;;
esac
[ -f calendar.txt.gpg ] || { echo "failed: calendar.txt.gpg does not exist yet"; exit 1; }
# A throwaway keyring with only the key file $1 in it, for checking your work.
other() {
  export GNUPGHOME=$(mktemp -d)
  trap 'gpgconf --kill gpg-agent; rm -rf "$GNUPGHOME"' EXIT
  gpg --batch -q --import "$1" 2>/dev/null
}
other "$CHALLENGE/alin.sec.asc"
plain=$(gpg --batch -q -d calendar.txt.gpg 2>/dev/null) || { echo "failed: Alin can't decrypt calendar.txt.gpg"; exit 1; }
[ "$plain" = "$(cat "$CHALLENGE/start/calendar.txt")" ] || { echo "failed: it decrypts, but not to calendar.txt"; exit 1; }
echo "right"
