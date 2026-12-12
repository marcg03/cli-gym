# Answer: Make systemd keep the cores

```sh
coredumpctl info ledger              # Storage: none
systemd-analyze cat-config systemd/coredump.conf    # Storage=none
printf '[Coredump]\nStorage=external\n' > /etc/systemd/coredump.conf.d/keep.conf
```

- `coredump.conf` decides what systemd-coredump keeps: `Storage=external`
  (the default: a file in /var/lib/systemd/coredump), `journal` (inside the
  journal entry) or `none` (log the crash only). `ProcessSizeMax=` and
  `ExternalSizeMax=` cap the size kept, `MaxUse=` and `KeepFree=` the disk
  used.
- systemd-coredump reads it on each crash: no restart needed. Put changes in
  a drop-in under `/etc/systemd/coredump.conf.d/` (NixOS:
  `systemd.coredump.settings.Coredump`).

**Remember:** `coredump.conf` `Storage=external`; `cat-config`.
