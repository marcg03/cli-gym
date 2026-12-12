mkdir -p /run/udev/rules.d
echo 'KERNEL=="vda", SYMLINK+="backup"' > /run/udev/rules.d/90-backup.rules
udevadm control --reload
udevadm trigger --sysname-match=vda --settle
