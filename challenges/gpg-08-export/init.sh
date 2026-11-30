gpgconf --kill all 2>/dev/null; rm -rf .gnupg; mkdir -m 700 .gnupg
gpg --batch -q --passphrase '' --quick-gen-key 'Marc <marc@gym.local>' default default never 2>/dev/null
