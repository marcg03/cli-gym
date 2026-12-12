# Answer: Read a boot by its ID

```sh
journalctl -b 5172d303e3ad61b490342911f993ebfd -k
journalctl -b 5172d303e3ad61b490342911f993ebfd -1   # the boot before that one
```

- A boot ID never changes, unlike offsets, which shift at every boot: use it in
  notes and bug reports. Your current one is in
  `/proc/sys/kernel/random/boot_id`.
- `-k` keeps the kernel messages, like `dmesg` for that boot.

**Remember:** `journalctl -b BOOT_ID`.
