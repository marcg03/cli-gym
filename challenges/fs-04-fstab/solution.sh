cp --remove-destination "$(readlink -f /etc/fstab)" /etc/fstab
chmod u+w /etc/fstab
echo "UUID=$(blkid -s UUID -o value /dev/vda) /data ext4 defaults 0 2" >> /etc/fstab
mkdir -p /data
mount -a
