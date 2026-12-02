printf "gym\nbackup\n" | cryptsetup luksAddKey --pbkdf-memory 65536 /dev/vda
