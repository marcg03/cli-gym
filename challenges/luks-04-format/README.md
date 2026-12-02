# Answer: Encrypt a disk

```sh
cryptsetup luksFormat /dev/vda     # type YES, then the passphrase twice
cryptsetup open /dev/vda vault     # asks for the passphrase
cryptsetup status vault
```

- `luksFormat` writes a LUKS header to the disk. Everything on it is lost.
- `open` unlocks it and maps the decrypted view to `/dev/mapper/vault`. That is
  the device you put a filesystem on. `close vault` locks it again.
- `luksDump /dev/vda` shows the header: cipher and key slots.

**Remember:** `cryptsetup luksFormat dev`, then `cryptsetup open dev name`.
