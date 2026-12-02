# Answer: Tell if a disk is encrypted

```sh
lsblk -f                    # FSTYPE crypto_LUKS
cryptsetup isLuks /dev/vda && echo yes
```

**Remember:** `lsblk -f` shows `crypto_LUKS`.
