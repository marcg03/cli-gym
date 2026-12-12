# Your keyring and password store: import the key, then remove the key file.
export GNUPGHOME="$HOME/.gnupg"; mkdir -p -m 700 "$GNUPGHOME"
gpg --batch -q --import .keys/marc.sec.asc 2>/dev/null
echo '7ABF44FCB730C2F51964BE6170736CB82A257F01:6:' | gpg --batch -q --import-ownertrust 2>/dev/null
pass init marc@example.org >/dev/null
rm -rf .keys
