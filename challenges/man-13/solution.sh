man 5 systemd.timer | sed -n '/^ *AccuracySec=$/,/Defaults to/p' | grep -o 'Defaults to [^.]*' | cut -d' ' -f3 > out.txt
