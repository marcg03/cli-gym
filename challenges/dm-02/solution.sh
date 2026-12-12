dmsetup create half --table "0 $(( $(blockdev --getsz /dev/vda) / 2 )) linear /dev/vda 0"
