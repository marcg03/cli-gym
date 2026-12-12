systemctl list-units --type=service --state=running --no-legend --plain | awk '{print $1}' > out.txt
