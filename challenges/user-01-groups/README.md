# Answer: List a user's groups

```sh
id -nG alice > out.txt
```

- `id alice` shows the user ID, main group and all groups. `-u` prints just the
  user ID, `-g` the main group's ID, `-G` all group IDs, and `-n` names instead.
- `id` alone is about you. `whoami` prints only your name.

**Remember:** `id -nG user` lists the groups.
