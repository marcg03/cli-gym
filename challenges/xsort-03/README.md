# Answer: List branches by last commit date

```sh
git -C repo branch --sort=-committerdate --format='%(refname:short)' > out.txt
```

- `--sort=` takes a field name; a leading `-` means descending. git uses this in
  `branch`, `tag` and `for-each-ref`. `--format='%(refname:short)'` drops the
  `* ` markers.
- ps uses the same `-` (`ps --sort=-%mem`); sort uses `-r`; `ls -t` is newest
  first already and `-r` flips it.

**Remember:** `git branch --sort=-committerdate` (leading `-` = descending).
