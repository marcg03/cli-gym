# Answer: Tell if a disk is encrypted

```sh
lsblk -npo NAME,FSTYPE /dev/vda /dev/vdb | awk '$2 == "crypto_LUKS" { print $1 }' > out.txt
lsblk -f                    # FSTYPE crypto_LUKS
cryptsetup isLuks /dev/vda && echo yes
```

**Remember:** `lsblk -f` shows `crypto_LUKS`.
