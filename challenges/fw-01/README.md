# Answer: Fix a driver missing its firmware

```sh
modprobe ledger                # Operation not permitted / No such file or directory
dmesg | tail                   # Direct firmware load for gym/ledger.bin failed with error -2
modinfo -F firmware ledger     # gym/ledger.bin: what it asks for
mkdir -p /lib/firmware/gym && cp /root/vendor/ledger.bin /lib/firmware/gym/
modprobe ledger
```

- Error -2 is ENOENT: the file isn't in any firmware folder. The path in the
  message is relative to them.
- The kernel always tries `/lib/firmware/` too, even on NixOS where it doesn't
  exist until you make it. For good on NixOS: add a package to `hardware.firmware`.
- WiFi cards that "have no interface" after an install are often this: check `dmesg`
  for "firmware" and install the vendor's package (`linux-firmware`, `firmware-iwlwifi`).

**Remember:** a driver that won't start: `dmesg | grep -i firmware`, `modinfo -F firmware`.
