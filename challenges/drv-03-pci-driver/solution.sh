lspci -k | grep -A3 -i 'block' | awk -F': ' '/Kernel driver in use/ { print $2 }' > out.txt
