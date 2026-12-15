rip=$(eu-readelf -n core | awk '/rip:/ {print $4; exit}')
eu-unstrip -n --core core | while read -r range id file rest; do
    base=$((${range%+*})); size=$((${range#*+}))
    if [ $((rip)) -ge $base ] && [ $((rip)) -lt $((base + size)) ]; then
        printf '%s 0x%x\n' "${file##*/}" $((rip - base))
    fi
done > out.txt
