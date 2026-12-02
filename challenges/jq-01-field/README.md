# Answer: Read a nested field

```sh
jq .service.db.host config.json > out.txt
```

- `.a.b.c` walks into objects. jq prints JSON, so strings keep their quotes.

**Remember:** `jq .a.b file`.
