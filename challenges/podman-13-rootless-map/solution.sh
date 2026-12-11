su - alice -c 'podman unshare cat /proc/self/uid_map' | awk '$1 == 1 { print $2 }' > /tmp/m && su - alice -c "cat /tmp/m > ~/out.txt"
