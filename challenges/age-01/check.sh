#!/usr/bin/env bash
# key.txt must be an age identity: age-keygen -y can derive its public key.
[ -f key.txt ] || { echo "failed: key.txt does not exist yet"; exit 1; }
if ! pub=$(age-keygen -y key.txt 2>/dev/null); then
  echo "failed: key.txt does not hold an age secret key (AGE-SECRET-KEY-1...)"; exit 1
fi
echo "right: its public key is $pub"
