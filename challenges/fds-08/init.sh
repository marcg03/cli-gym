# 3000 sales, big enough that a program reading ahead takes some rows but not all.
awk 'BEGIN { print "id,shop,amount"
  for (i = 1; i <= 3000; i++) printf "%d,shop%02d,%d\n", i, i * 7 % 40, i * 7919 % 100003 }' | gzip -n > sales.csv.gz
