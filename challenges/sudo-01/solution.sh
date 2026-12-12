sudo -l -U alice | grep -o '/run/current-system/sw/bin/journalctl' | head -1 > out.txt
