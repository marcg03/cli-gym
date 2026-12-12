systemctl --failed --plain --no-legend | awk '{print $1}' > out.txt
