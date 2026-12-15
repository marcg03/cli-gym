# Answer: Show only one user's processes

```sh
top -b -n 1 -u alice > out.txt
```

- `-u USER` matches the effective user (name or number); `-u '!alice'` shows
  everyone else. `-U USER` matches any of real, effective, saved or
  filesystem user. Interactive: `u` and `U`, empty to clear.
- `-u`, `-U` and `-p` can't be combined.

**Remember:** `top -u alice`.
