gpgconf --kill all 2>/dev/null; rm -rf .gnupg; mkdir -m 700 .gnupg
d=$PWD
export GNUPGHOME=$(mktemp -d)
gpg --batch -q --passphrase '' --quick-gen-key 'Ana <ana@gym.local>' default default never 2>/dev/null
gpg -q --armor --export ana@gym.local > "$d/ana.asc"
gpgconf --kill all
