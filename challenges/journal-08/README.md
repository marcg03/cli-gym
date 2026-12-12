# Answer: Filter by a journal field

```sh
journalctl _COMM=mixed -o cat > out.txt
```

- Every entry has fields: `_COMM`, `_PID`, `_UID`, `_SYSTEMD_UNIT`... Match one
  with `FIELD=value`. `-o verbose` shows them all, `-F FIELD` lists its values.

**Remember:** `journalctl FIELD=value`.
