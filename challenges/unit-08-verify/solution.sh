systemd-analyze verify /etc/systemd/system/broken.service 2>&1 | sed -n "s/.*Unknown key[^']*'\([^']*\)'.*/\1/p" > out.txt
