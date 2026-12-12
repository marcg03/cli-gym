# Answer: Edit in place and keep a backup

```sh
sed -i.bak 's/port = 80$/port = 8080/' web.conf
```

- `-i.bak` edits in place and first saves the original as `web.conf.bak`. Any
  suffix works, written right after `-i`, with no space.
- `$` keeps `port = 8080` from becoming `port = 808080` if you run it twice.

**Remember:** `sed -i.bak` edits and keeps a backup.
