# Answer: See what a user may run with sudo

```sh
sudo -l -U alice | grep -o '/run/current-system/sw/bin/journalctl' | head -1 > out.txt
sudo -l -U alice    # what alice may run (as root)
```

**Remember:** `sudo -l`.
