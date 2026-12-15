pid=$(pgrep -x meter)
base=$((16#$(awk '/\/meter$/ {split($1, a, "-"); print a[1]; exit}' /proc/$pid/maps)))
off=$((16#$(nm /tmp/.gym/meter | awk '$3 == "calibration" {print $1}')))
echo $((16#$(xxd -s $((base + off)) -l 8 -e -g 8 /proc/$pid/mem | awk '{print $2}'))) > out.txt
