# Answer: Find the boot that crashed

```sh
for b in $(seq -8 -1); do echo "$b: $(journalctl -b $b -n 1 -o cat)"; done
journalctl -b -6 -e        # jump to the end of that boot's log
```

- A boot whose log just stops crashed, froze or lost power. Its last lines are
  the best clue; here a soft lockup: a CPU stuck in the kernel.
- `-n 1` is the last entry; `-e` opens the pager at the end.

**Remember:** `journalctl -b -N -n 20` on the boot that stops short.
