for v in v1 v2; do
    id=$(readelf -n $v/walk | sed -n 's/.*Build ID: //p')
    if eu-unstrip -n --core core | grep -q "$id"; then echo $v > out.txt; fi
done
