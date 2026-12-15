mkdir -p data/orders data/invoices
for f in orders/jan.csv orders/feb.csv invoices/0001.pdf invoices/0002.pdf notes.txt; do echo "$f" > "data/$f"; done
touch -d '2026-11-01 10:00' data/orders/jan.csv data/invoices/0001.pdf data/notes.txt data/orders data/invoices
touch -d '2026-12-01 00:00' .last-backup
echo more >> data/orders/feb.csv
echo 'new' > 'data/invoices/0003 credit.pdf'
echo fix >> data/notes.txt
touch -d '2026-12-10 09:00' data/orders/feb.csv 'data/invoices/0003 credit.pdf' data/notes.txt data/invoices data/orders data
touch -d '2026-11-15 09:00' data/invoices/0002.pdf
