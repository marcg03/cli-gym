# Answer: See how long an earlier boot took

```sh
journalctl -b -1 -g 'Startup finished' -o cat
# Startup finished in 1.396s (kernel) + 4.689s (userspace) = 6.085s.
systemd-analyze               # the same, for this boot only
```

- `-g` (`--grep`) filters messages by a regular expression, case-insensitive
  when it is all lowercase.

**Remember:** `journalctl -b -1 -g 'Startup finished'`.
