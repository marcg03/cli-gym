unshare -m sh -c 'mount --bind /srv/jail /srv/jail; cd /srv/jail; pivot_root . oldroot; exec /bin/sh -c "umount -l /oldroot; exec sleep 1000"' > /dev/null 2>&1 &
sleep 1
