unshare -u sh -c 'hostname box; exec sleep 1000' > /dev/null 2>&1 &
sleep 1
