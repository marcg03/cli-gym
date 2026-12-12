# Answer: Choose git log's columns

```sh
git -C repo log --format='%an: %s' > out.txt
```

- git picks fields with `--format` (`--pretty=format:`): `%h` short hash, `%an`
  author, `%ad` date, `%s` subject. `for-each-ref --format` uses names instead:
  `%(refname:short)`.
- Other tools: `ps -o`, `lsblk -o`, `findmnt -o`, `lvs -o` (`-o +field` adds to
  the default), `df --output=`, `systemctl show -p Prop --value`, `nmcli -f`.

**Remember:** `git log --format='%an: %s'` picks columns.
