# Answer: Read a LUKS header

```sh
cryptsetup luksDump /dev/vda | awk '$1 == "cipher:" { print $2; exit }' > out.txt
```

- The header shows the LUKS version, the data segment's cipher and key size, and
  each key slot with its key derivation (argon2id on LUKS2).
- Back it up: `cryptsetup luksHeaderBackup dev --header-backup-file f`. A damaged
  header without a backup means the data is gone.

**Remember:** `cryptsetup luksDump dev`.
