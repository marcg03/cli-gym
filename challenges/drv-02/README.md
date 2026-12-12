# Answer: Find a disk's driver

```sh
basename "$(readlink /sys/block/vda/device/driver)" > out.txt
readlink /sys/block/vda/device/driver     # .../drivers/virtio_blk
udevadm info -a /dev/vda | grep DRIVERS
```

- Every device in `/sys` has a `driver` link to the driver bound to it.
- `udevadm info -a` walks up from the device to its parents and shows the driver
  of each: here `virtio_blk` for the disk and `virtio-pci` for its PCI device.
- For network interfaces: `/sys/class/net/<name>/device/driver`, or `ethtool -i`.

**Remember:** `/sys/.../device/driver` names the driver.
