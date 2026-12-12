# Answer: List every bind mount

```sh
findmnt -o TARGET,SOURCE,FSROOT
# /srv   /dev/vda[/srv]   /srv
findmnt -rn -o TARGET,FSROOT | awk '$2 != "/" { print $1 }' > out.txt
```

- FSROOT is the folder of the filesystem that is shown at the mount point: `/`
  for a normal mount, the source folder for a bind. That's the reliable test:
  `dev[/path]` in SOURCE is only for display.
- Btrfs subvolumes have an FSROOT too (`/@home`).

**Remember:** a bind mount has FSROOT other than `/`.
