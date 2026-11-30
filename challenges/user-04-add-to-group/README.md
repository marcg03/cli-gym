# Answer: Add a user to a group

```sh
usermod -aG devs alice
```

- `-G` sets the list of extra groups and `-a` (append) adds to it. Without `-a`,
  alice would lose her other groups.
- `gpasswd -a alice devs` does the same. The user has to log in again to get it.

**Remember:** `usermod -aG group user`, never without `-a`.
