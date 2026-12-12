#!/usr/bin/env bash
[ -f marc.asc ] || { echo "failed: marc.asc does not exist yet"; exit 1; }
grep -q -- '-----BEGIN PGP PUBLIC KEY BLOCK-----' marc.asc || { echo "failed: marc.asc is not a text public key block"; exit 1; }
grep -q 'PRIVATE KEY' marc.asc && { echo "failed: marc.asc holds your secret key too"; exit 1; }
fpr=$(gpg --batch --with-colons --show-keys marc.asc 2>/dev/null | awk -F: '$1 == "fpr" { print $10; exit }')
[ "$fpr" = 7ABF44FCB730C2F51964BE6170736CB82A257F01 ] || { echo "failed: marc.asc is not your key (got ${fpr:-nothing})"; exit 1; }
echo "right"
