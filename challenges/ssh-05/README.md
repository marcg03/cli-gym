# Answer: Forget a changed host key

```sh
ssh-keygen -R db.gym             # in ~/.ssh/known_hosts; -f picks another file
ssh-keygen -F db.gym             # find it
```

- `-R` works with hashed entries too, where the host name is unreadable, and
  keeps a backup in `known_hosts.old`. Only do it when you know why the key
  changed.

**Remember:** `ssh-keygen -R host`, `-F host`.
