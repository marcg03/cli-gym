systemctl list-units -t slice --plain --no-legend | awk '{print $1}' > out.txt
