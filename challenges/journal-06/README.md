# Answer: Show kernel messages

```sh
journalctl -k -g 'Command line' -o cat > out.txt
```

- `-k` shows kernel messages of this boot, like `dmesg`.

**Remember:** `journalctl -k`.
