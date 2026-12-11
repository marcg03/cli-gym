# Answer: Overwrite an existing archive with gzip

```sh
gzip -f data.txt
```

- Without a terminal to ask on, gzip refuses to overwrite and exits with an
  error. `-f` (force) overwrites.
- "Don't ask" differs per tool: `rm -f`, `cp -f`, `mv -f`, `ln -f`, `gzip -f`,
  `unzip -o`, `apt -y`, `gpg --batch --yes`, `parted -s`, `mkfs.ext4 -F`,
  `cryptsetup -q`, `ssh-keygen ... <<< y`, `yes | cmd`.

**Remember:** gzip won't overwrite without `-f`.
