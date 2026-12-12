systemd-analyze timespan 150min | sed -n 's/^ *Human: //p' > out.txt
