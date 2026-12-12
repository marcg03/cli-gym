gpg --with-colons --fingerprint alin@example.org | awk -F: '$1 == "fpr" { print $10; exit }' > fingerprint.txt
