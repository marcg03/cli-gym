for b in $(seq -8 -1); do journalctl -b "$b" -n 1 -o cat; done | grep -v 'powering down' > out.txt
