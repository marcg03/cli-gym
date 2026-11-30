gpgconf --kill all 2>/dev/null; rm -rf .gnupg; mkdir -m 700 .gnupg
gpg --batch -q --passphrase '' --quick-gen-key 'Ana <ana@gym.local>' default default never 2>/dev/null
gpg --batch --yes --delete-secret-keys $(gpg --with-colons -k ana@gym.local | awk -F: '/^fpr/ {print $10; exit}') 2>/dev/null
