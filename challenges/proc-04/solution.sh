lsof /var/log/ledger.log | awk 'NR == 2 {print $1}' > out.txt
