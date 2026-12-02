# Answer: Open LUKS with TRIM

```sh
cryptsetup open --allow-discards /dev/vda vault
cryptsetup status vault       # flags: discards
```

- An SSD needs TRIM to know which blocks are free. dm-crypt blocks it by default,
  because it reveals which blocks are unused.
- For good: `discard` in `/etc/crypttab`, or `--persistent` to store the flag in
  the LUKS2 header (NixOS: `allowDiscards = true`).

**Remember:** `cryptsetup open --allow-discards`.
