systemd-analyze security --offline=yes /root/web.service | grep -o 'Overall exposure level.*' | grep -oE '[0-9]+\.[0-9]+' > out.txt
