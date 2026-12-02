# Your keyring: import the keys, then remove the key files.
export GNUPGHOME="$HOME/.gnupg"; mkdir -p -m 700 "$GNUPGHOME"
gpg --batch -q --import .keys/alin.pub.asc 2>/dev/null
echo '03A00A327289CC4400F00B6019D4635ADC810F0F:6:' | gpg --batch -q --import-ownertrust 2>/dev/null
rm -rf .keys
