gpg -q --import ana.asc
gpg --with-colons --fingerprint ana@gym.local | awk -F: '/^fpr/ {print $10; exit}' > out.txt
