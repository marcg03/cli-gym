# Your keyring: import the keys, then remove the key files.
export GNUPGHOME="$HOME/.gnupg"; mkdir -p -m 700 "$GNUPGHOME"
gpg --batch -q --import .keys/marc.sec.asc 2>/dev/null
echo '7ABF44FCB730C2F51964BE6170736CB82A257F01:6:' | gpg --batch -q --import-ownertrust 2>/dev/null
gpg --batch -q --import .keys/alin.pub.asc 2>/dev/null
rm -rf .keys
