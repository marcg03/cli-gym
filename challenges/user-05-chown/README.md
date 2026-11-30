# Answer: Change a file's owner and group

```sh
chown alice:devs report.txt
```

- `chown user:group file` changes both, `chown user file` only the owner, and
  `chgrp group file` only the group.
- Only root can give a file away.

**Remember:** `chown user:group file`.
