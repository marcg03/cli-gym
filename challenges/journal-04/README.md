# Answer: Show only errors

```sh
journalctl -u mixed -p err -o cat > out.txt
```

- `-p err` shows `err` and more severe: `emerg alert crit err warning notice info
  debug`, or numbers 0 to 7. `-p warning..err` is a range.

**Remember:** `journalctl -p err`.
