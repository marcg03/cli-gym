ip route show 172.30.0.0/16 | awk '{ print $3 }' > out.txt
