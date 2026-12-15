id=$(eu-unstrip -n --core core | awk '$NF ~ /ledger$/ || $4 ~ /ledger$/ {print $2; exit}' | cut -d@ -f1)
for f in debug/*.debug; do
    if readelf -n "$f" | grep -q "Build ID: $id"; then
        gdb -q -batch -ex "symbol-file $f" -ex bt ./ledger core 2>/dev/null | grep '^#0' | tail -1 | sed 's/.* in //; s/ (.*//' > out.txt
    fi
done
