sshd -T | awk '$1 == "passwordauthentication" {print $2}' > out.txt
