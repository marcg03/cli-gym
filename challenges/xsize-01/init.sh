mkdir -p files
: > files/empty
head -c 2000 /dev/zero > files/small
head -c 900000 /dev/zero > files/medium
head -c 2000000 /dev/zero > files/large
