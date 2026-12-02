#!/usr/bin/env bash
[ -f deploy.txt.gpg ] || { echo "failed: deploy.txt.gpg does not exist yet"; exit 1; }
# A throwaway keyring with only the key file $1 in it, for checking your work.
other() {
  export GNUPGHOME=$(mktemp -d)
  trap 'gpgconf --kill gpg-agent; rm -rf "$GNUPGHOME"' EXIT
  gpg --batch -q --import "$1" 2>/dev/null
}
other "$CHALLENGE/alin.sec.asc"
plain=$(gpg --batch -q -d deploy.txt.gpg 2>/dev/null) || { echo "failed: Alin can't decrypt deploy.txt.gpg"; exit 1; }
[ "$plain" = "$(cat "$CHALLENGE/start/deploy.txt")" ] || { echo "failed: it decrypts, but not to deploy.txt"; exit 1; }
echo "right"
