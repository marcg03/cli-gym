# Answer: Show the newest first

```sh
journalctl -u chatty -r -o cat > out.txt
```

- `-r` (reverse) puts the newest entries first.

**Remember:** `journalctl -r`.
