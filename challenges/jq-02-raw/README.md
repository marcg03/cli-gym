# Answer: Print strings without quotes

```sh
jq -r .service.db.host config.json
```

- `-r` prints strings raw: what you want in shell variables. `-j` also drops
  the newline.

**Remember:** `jq -r` in scripts.
