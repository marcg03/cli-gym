sgdisk -n 1:0:+100M -t 1:ef00 -n 2:0:0 /dev/vda
partprobe /dev/vda; udevadm settle
