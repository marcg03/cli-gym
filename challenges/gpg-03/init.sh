# Your keyring: import the keys, then remove the key files.
export GNUPGHOME="$HOME/.gnupg"; mkdir -p -m 700 "$GNUPGHOME"
gpg --batch -q --import .keys/alin.pub.asc 2>/dev/null
rm -rf .keys
