sed -i 's/SYMLINK==/SYMLINK+=/' /run/udev/rules.d/90-backup.rules
udevadm control --reload
udevadm trigger --sysname-match=vda --settle
