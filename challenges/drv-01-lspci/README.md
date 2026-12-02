# Answer: List the PCI devices

```sh
lspci          # one line per device: address, class, vendor and model
lspci -nn      # with the [vendor:device] IDs, for searching a driver
lsusb          # the same for USB (none in this VM)
```

**Remember:** `lspci`, `lsusb`.
