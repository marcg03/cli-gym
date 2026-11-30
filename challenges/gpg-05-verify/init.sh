gpgconf --kill all 2>/dev/null; rm -rf .gnupg; mkdir -m 700 .gnupg
gpg --batch -q --passphrase '' --quick-gen-key 'Marc <marc@gym.local>' default default never 2>/dev/null
for n in 1 2 3; do printf 'total %s\n' $((n * 100)) > report-$n.txt; gpg -q -b -o report-$n.txt.sig report-$n.txt; done
printf 'total 999\n' > report-1.txt
printf 'total 300 \n' > report-3.txt
