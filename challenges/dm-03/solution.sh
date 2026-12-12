dmsetup reload data --table "0 $(blockdev --getsz /dev/vda) linear /dev/vda 0"
dmsetup resume data
