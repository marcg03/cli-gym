# Answer: Remove a whole crontab

```
crontab -r
```

- It asks nothing, and `r` sits next to `e` on the keyboard: a slip of
  `crontab -e` wipes every job. `crontab -i -r` asks first, and
  `crontab -l > crontab.bak` keeps a copy. cronie also saves the last one in
  `~/.cache/crontab/crontab.bak`.

**Remember:** `crontab -r` removes all, without asking.
