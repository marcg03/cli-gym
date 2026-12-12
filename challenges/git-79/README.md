# Answer: Turn commits into patch files

```sh
git format-patch -2 -o patches
```

- One file per commit, with author, date and message: what mailing-list
  projects (the kernel) send. `git send-email` mails them.

**Remember:** `git format-patch -N -o dir`.
