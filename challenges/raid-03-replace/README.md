# Answer: Replace a failed RAID disk

```sh
mdadm /dev/md0 --remove /dev/vdb      # take the failed disk out
mdadm /dev/md0 --add /dev/vdc         # add the new one: it rebuilds onto it
cat /proc/mdstat                      # recovery = 42.0% ... then [UU]
```

- A disk must be marked failed (`--fail`) before `--remove`; here it already is
  here. `--replace` copies to a new disk while the old one still works.
- During the rebuild the array has no redundancy: the classic moment a second
  disk dies.

**Remember:** `mdadm md --remove old`, `mdadm md --add new`, watch `/proc/mdstat`.
