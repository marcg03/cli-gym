#!/usr/bin/env bash
id=$HOME/.password-store/.gpg-id
[ -f "$id" ] || { echo "failed: there is no ~/.password-store/.gpg-id yet"; exit 1; }
k=$(head -n 1 "$id")
fpr=$(gpg --batch --with-colons -k "$k" 2>/dev/null | awk -F: '$1 == "fpr" { print $10; exit }')
[ "$fpr" = 7ABF44FCB730C2F51964BE6170736CB82A257F01 ] || { echo "failed: the store is for '$k', not your key marc@example.org"; exit 1; }
echo "right"
