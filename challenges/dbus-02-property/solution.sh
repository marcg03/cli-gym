busctl get-property org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager Version | sed 's/^s "//; s/"$//' > out.txt
