gpgconf --kill all 2>/dev/null; rm -rf .gnupg; mkdir -m 700 .gnupg
gpg --batch -q --passphrase '' --quick-gen-key 'Marc <marc@gym.local>' default default never 2>/dev/null
printf 'id,qty\n1,4\n2,9\n' | gpg -q --trust-model always -e -r marc@gym.local -o orders.csv.gpg
