lsblk -nro TYPE /dev/vda | grep -c part > out.txt
