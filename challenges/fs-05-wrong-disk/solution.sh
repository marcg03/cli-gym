sed -i 's|^/dev/vdb /data|LABEL=data /data|' /etc/fstab
umount /data
mount -a
