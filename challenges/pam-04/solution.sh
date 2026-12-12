for u in $(cat users.txt); do
  if ! pamtester login "$u" acct_mgmt >/dev/null 2>&1; then echo "$u"; fi
done > out.txt
