# Answer: Run a command as nobody without su

```sh
setpriv --reuid=nobody --regid=nogroup --clear-groups "$@"
```

- `setpriv` changes credentials and execs, nothing more: no PAM, no login
  shell, no password, unlike `su` or `runuser`. It must run as root.
- Without `--clear-groups` (or `--keep-groups`, `--init-groups`) it refuses,
  since root's supplementary groups would stay.

**Remember:** `setpriv --reuid= --regid= --clear-groups`.
