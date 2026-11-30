cryptsetup luksDump /dev/vda | awk '$1 == "cipher:" { print $2; exit }' > out.txt
