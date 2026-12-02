mdadm --detail /dev/md0 | awk '/faulty/ { print $NF }' > out.txt
