# Answer: Make several names at once

```sh
touch report-{jan,feb,mar}.txt
```

- `{a,b,c}` makes one word per item, with the text around it kept, before the
  command runs: `touch report-jan.txt report-feb.txt report-mar.txt`.
- A classic: `cp config{,.bak}` copies config to config.bak.

**Remember:** `pre{a,b}post` expands to several words.
