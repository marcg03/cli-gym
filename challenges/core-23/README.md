# Answer: Extract a core from systemd

```sh
coredumpctl dump -o indexer.core indexer
```

- systemd-coredump stores cores compressed (`.zst`) under
  `/var/lib/systemd/coredump/`. `dump` writes the latest matching one,
  decompressed, to a file (`-o`) or stdout: to keep it, send it to someone,
  or load it later with `gdb /opt/indexer/indexer indexer.core`.
- Stored cores are deleted after a few days (systemd-tmpfiles) or when they
  pass `MaxUse=` in `coredump.conf`.

**Remember:** `coredumpctl dump -o FILE NAME`.
