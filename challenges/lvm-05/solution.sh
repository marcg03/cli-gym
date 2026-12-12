pvcreate /dev/vda /dev/vdb
vgcreate data /dev/vda /dev/vdb
lvcreate -L 700M -n web data
