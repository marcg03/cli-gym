# Answer: Find a PCI device's driver

```sh
lspci -k | grep -A3 -i 'block' | awk -F': ' '/Kernel driver in use/ { print $2 }' > out.txt
```

```
00:05.0 SCSI storage controller: Red Hat, Inc. Virtio 1.0 block device (rev 01)
        Subsystem: Red Hat, Inc. Device 1100
        Kernel driver in use: virtio-pci
```

- `lspci -k` adds the driver in use and the modules that could drive each device.
  It is the first command when a card "doesn't work": no driver in use means no
  module claimed it.
- `lsusb -t` shows the same for USB devices.

**Remember:** `lspci -k` shows "Kernel driver in use".
