#!/bin/sh
unshare -m --propagation unchanged sh -c 'mount -t tmpfs gym /srv/drop; findmnt -n -o FSTYPE /srv/drop > /root/inside.txt'
