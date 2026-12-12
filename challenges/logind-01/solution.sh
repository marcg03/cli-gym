loginctl list-sessions --no-legend | awk 'NR == 1 { print $1 }' > out.txt
