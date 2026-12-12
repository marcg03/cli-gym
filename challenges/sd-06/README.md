# Answer: Set the time zone

```sh
timedatectl set-timezone Europe/Lisbon
```

- `timedatectl` shows local time, UTC, time zone and whether NTP sync is on.
  `list-timezones` lists names, `set-ntp true` turns sync on.

**Remember:** `timedatectl set-timezone Area/City`.
