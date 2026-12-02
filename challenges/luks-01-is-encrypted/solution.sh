lsblk -npo NAME,FSTYPE /dev/vda /dev/vdb | awk '$2 == "crypto_LUKS" { print $1 }' > out.txt
