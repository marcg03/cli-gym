#!/usr/bin/env bash
[ -f backup.txt.gpg ] || { echo "failed: backup.txt.gpg does not exist yet"; exit 1; }
# A throwaway keyring, so neither your keys nor a cached passphrase can help.
export GNUPGHOME=$(mktemp -d)
trap 'gpgconf --kill gpg-agent; rm -rf "$GNUPGHOME"' EXIT
plain=$(gpg --batch -q --pinentry-mode loopback --passphrase lunar-kettle-42 -d backup.txt.gpg 2>/dev/null) \
  || { echo "failed: backup.txt.gpg does not decrypt with the passphrase lunar-kettle-42"; exit 1; }
[ "$plain" = "$(cat "$CHALLENGE/start/backup.txt")" ] || { echo "failed: it decrypts, but not to backup.txt"; exit 1; }
echo "right"
