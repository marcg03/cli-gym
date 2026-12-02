# Answer: Mount a filesystem at boot

```sh
blkid /dev/vda                    # UUID="1b2c..."
echo 'UUID=1b2c... /data ext4 defaults 0 2' >> /etc/fstab
mkdir -p /data
mount -a                          # mounts everything in fstab: test before rebooting
findmnt --verify                  # checks fstab for mistakes
```

- The fields: what, where, type, options, dump (0), fsck order (1 for /, 2 for
  others, 0 for none).
- `nofail` keeps the boot going if the disk is missing. Without it, a typo in fstab
  drops you into an emergency shell.
- Under systemd, each line becomes a `.mount` unit: after editing, run
  `systemctl daemon-reload`.

**Remember:** `UUID=... dir type defaults 0 2`, then `mount -a`.
