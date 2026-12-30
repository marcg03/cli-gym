# 20000 orders; the loader hangs after order 13704.
awk 'BEGIN { for (i = 1; i <= 20000; i++) printf "%d,item%d,%d\n", i, i * 31 % 977, i % 9 + 1 }' > orders.csv
