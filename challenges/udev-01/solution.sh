echo /dev/disk/by-uuid/$(blkid -s UUID -o value /dev/vda) > out.txt
