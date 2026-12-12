# Answer: Let the owner run a file

```sh
chmod u+x deploy.sh
```

- `ls -l` shows permissions as `rwxr--r--`: read, write and execute for the
  owner (u), the group (g) and others (o).
- `chmod u+x` adds x for the owner. `+x` alone would add it for everyone.
- `-` removes and `=` sets exactly: `chmod go=r`.

**Remember:** `chmod u+x file`.
