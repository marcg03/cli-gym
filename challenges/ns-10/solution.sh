unshare -m sh -c 'mount -t tmpfs none /srv; exec sleep 1000' > /dev/null 2>&1 &
sleep 1
