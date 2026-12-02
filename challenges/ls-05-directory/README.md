# Answer: List a folder, not its contents

```sh
ls -d box/a* > out.txt
```

- Given a folder, ls lists what's inside it. `-d` lists the folder itself:
  `ls -ld dir` shows the folder's own permissions.

**Remember:** `ls -d` for the folder itself.
