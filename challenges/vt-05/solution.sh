systemctl list-units --no-legend --plain 'serial-getty@*' | awk '{print $1}' > out.txt
