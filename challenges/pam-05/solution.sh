for u in $(cat users.txt); do
  if pamtester -I rhost=10.1.2.3 sshd "$u" acct_mgmt >/dev/null 2>&1; then echo "$u"; fi
done > out.txt
