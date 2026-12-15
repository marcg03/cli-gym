id=$(eu-unstrip -n --core core | awk '$NF ~ /\/walk$/ {print $2}' | cut -d@ -f1)
echo "debug/.build-id/${id:0:2}/${id:2}.debug" > out.txt
