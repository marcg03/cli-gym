journalctl -t su | grep 'authentication failure' | grep 'user=root' | sed 's/.*ruser=\([^ ]*\).*/\1/' > out.txt
