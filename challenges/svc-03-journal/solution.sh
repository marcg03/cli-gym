journalctl -u backup | grep -o 'storage-[0-9]*: connection refused' | cut -d: -f1 > out.txt
