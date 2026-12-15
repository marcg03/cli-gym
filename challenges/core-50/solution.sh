id=$(eu-unstrip -n --core core | awk '$NF ~ /app$/ {print $2; exit}' | cut -d@ -f1)
for r in releases/*/; do
    readelf -n $r/app | grep -q "Build ID: $id" || continue
    gdb -q -batch -ex bt $r/app core 2>/dev/null | grep -m1 '^#0.* at ' | sed 's/.*://' > out.txt
done
