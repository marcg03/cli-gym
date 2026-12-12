# Answer: Read a file behind closed folders

```sh
namei -l /srv/app/conf/app.ini     # the mode of every folder on the path
chmod o+x /srv/app /srv/app/conf
```

- Kernel: path lookup checks search permission (`x`) on every folder it walks
  through, for the caller. One closed folder anywhere on the path denies the
  file, whatever the file's own mode says.
- Here two folders were closed: fixing only the first still fails. `x` alone
  doesn't let others list them, and `secret.key` stays protected by its own
  `600`.

**Remember:** every folder on the path needs `x`; `namei -l` shows them all.
