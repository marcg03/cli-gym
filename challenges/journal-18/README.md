# Answer: Read the messages of one script

```sh
journalctl -t nightly-backup -o cat > out.txt
```

- `logger -t TAG msg` and `systemd-cat -t TAG cmd` set the identifier;
  services default to their program name. `-u` doesn't apply: cron or a
  shell script logs outside any unit of its own.
- `-t` is short for the match `SYSLOG_IDENTIFIER=...`; repeat it to OR
  several. `-T ID` excludes one.

**Remember:** `journalctl -t ID` (`--identifier`) shows the messages logged under SYSLOG_IDENTIFIER=ID.
