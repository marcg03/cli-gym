# Answer: Add a passphrase to LUKS

```sh
cryptsetup luksAddKey /dev/vda       # asks for an existing one, then the new one
cryptsetup luksDump /dev/vda         # Keyslots: 0 and 1
cryptsetup luksRemoveKey /dev/vda    # removes the passphrase you type
```

- LUKS encrypts the disk with one master key, stored once per key slot, each
  locked by a passphrase or key file. Adding a passphrase re-encrypts nothing.
- `luksAddKey dev keyfile` adds a key file instead (for `crypttab`).
- `luksKillSlot dev N` empties a slot by number.

**Remember:** `cryptsetup luksAddKey dev`.
