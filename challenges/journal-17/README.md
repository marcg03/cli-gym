# Answer: Find when a service started failing

```sh
journalctl -u backup -p err -o short-full      # first error, with its date
journalctl --list-boots                        # match the date to an offset
for b in $(seq -8 0); do echo "$b $(journalctl -b $b -u backup -p err -q | wc -l)"; done
```

- `-p err` keeps errors and worse. Once you know the first bad boot, read its
  log and the last good one side by side: what changed between them?
- `-o verbose` shows every field of an entry, `_BOOT_ID` included.

**Remember:** `journalctl -u unit -p err`, then match it to `--list-boots`.
