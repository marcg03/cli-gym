# Answer: Make htop refresh slowly

```sh
htop -d 50
```

- `-d` / `--delay` counts tenths of a second: `-d 50` is 5 seconds, and
  `-d 5` is half a second. The default is 15 (1.5 s).
- top's `-d` counts seconds, btop's `-u` milliseconds: three tools, three
  units.
- The delay is saved to `~/.config/htop/htoprc` (`delay=50`) when htop
  quits, so later runs keep it. Inside htop it is in F2, Display options.

**Remember:** `htop -d 50` = 5 s (tenths).
