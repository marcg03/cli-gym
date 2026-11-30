# Answer: Show only kernel errors

```sh
dmesg -l emerg,alert,crit,err     # -l lists the levels to show
dmesg -l err+                     # util-linux 2.39+: err and more severe
journalctl -k -p err              # the same from the journal
```

- Levels, most severe first: emerg, alert, crit, err, warn, notice, info, debug.
- `dmesg -x` shows each message's facility and level. `-H` pages it with colors.

**Remember:** `dmesg -l err,crit,alert,emerg`, or `journalctl -k -p err`.
