systemd-analyze calendar 'Mon..Fri 08,18:00' | sed -n 's/^ *Normalized form: //p' > out.txt
