chmod +x start.sh
# Dumps as sqlite3's .dump writes them. The one of invoices was cut short.
mkdir .d
for t in customers invoices orders stock; do
  { echo "BEGIN TRANSACTION;"; echo "CREATE TABLE $t (id INTEGER, name TEXT);"
    seq -f "INSERT INTO $t VALUES(%g,'x');" 200
    [ $t = invoices ] || echo "COMMIT;"; } > .d/$t.sql
done
tar -czf dumps.tar.gz -C .d .
rm -r .d
