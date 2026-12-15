rip=$(eu-readelf -n core | awk '/rip:/ {print $4; exit}')
base=$(eu-unstrip -n --core core | awk '$NF ~ /\/walk$/ {print $1}' | cut -d+ -f1)
addr2line -f -e walk.debug $(printf '0x%x' $((rip - base))) | sed 's/.*:\([0-9]*\).*/\1/' | paste -sd' ' > out.txt
