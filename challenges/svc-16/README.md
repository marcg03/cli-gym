# Answer: Print a unit file

```sh
systemctl cat greeter > out.txt
```

- `cat` prints the unit file and any drop-in files that change it, each with a
  `# /path` comment on top. It shows where a unit really comes from.

**Remember:** `systemctl cat name`.
