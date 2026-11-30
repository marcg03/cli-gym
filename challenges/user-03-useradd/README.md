# Answer: Create a user

```sh
useradd -m carol
```

- `useradd` adds the user to `/etc/passwd`. `-m` creates the home folder,
  `/home/carol`, and `-s /bin/bash` would set the shell.
- `passwd carol` sets a password. `userdel -r carol` removes the user and home.

**Remember:** `useradd -m name`.
