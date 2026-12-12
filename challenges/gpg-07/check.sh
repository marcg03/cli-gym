#!/usr/bin/env bash
[ -f SHA256SUMS.asc ] || { echo "failed: SHA256SUMS.asc does not exist yet"; exit 1; }
cmp -s SHA256SUMS "$CHALLENGE/start/SHA256SUMS" || { echo "failed: SHA256SUMS changed; the signature belongs in its own file"; exit 1; }
grep -q -- '-----BEGIN PGP SIGNATURE-----' SHA256SUMS.asc || { echo "failed: SHA256SUMS.asc is not a text signature"; exit 1; }
# A throwaway keyring with only the key file $1 in it, for checking your work.
other() {
  export GNUPGHOME=$(mktemp -d)
  trap 'gpgconf --kill gpg-agent; rm -rf "$GNUPGHOME"' EXIT
  gpg --batch -q --import "$1" 2>/dev/null
}
other "$CHALLENGE/marc.pub.asc"
gpg --batch -q --verify SHA256SUMS.asc SHA256SUMS 2>/dev/null || { echo "failed: SHA256SUMS.asc is not a good signature of SHA256SUMS by your key"; exit 1; }
echo "right"
