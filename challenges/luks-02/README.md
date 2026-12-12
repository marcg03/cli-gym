# Answer: Open an encrypted disk

```sh
cryptsetup open /dev/vda vault     # asks the passphrase
ls /dev/mapper/vault               # the decrypted disk: mount it, or mkfs it
lsblk                              # vault under vda, TYPE crypt
```

**Remember:** `cryptsetup open dev name`.
