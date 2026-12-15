gzip -l dump.sql.gz | awk 'NR == 2 {print $2}' > out.txt
