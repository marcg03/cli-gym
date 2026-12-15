a=$((16#$(nm gate | awk '$3 == "check_license" {print $1}')))
readelf -lW gate | awk '$1 == "LOAD" {print $2, $3, $5}' | while read -r off va sz; do
    if [ $a -ge $((va)) ] && [ $a -lt $((va + sz)) ]; then printf '0x%x\n' $((a - va + off)); fi
done > out.txt
