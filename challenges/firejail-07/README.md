# Answer: Show a firejail sandbox one folder of home

```sh
firejail --quiet --noprofile --whitelist=/root/work "$@"
```

- `--whitelist=PATH` turns the folder it's in (home, `/tmp`, `/opt`, `/srv`...)
  into a tmpfs where only the listed paths appear: an allow list.

**Remember:** `--whitelist=PATH`.
