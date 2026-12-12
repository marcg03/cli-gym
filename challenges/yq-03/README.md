# Answer: Edit a YAML file in place

```sh
yq -i '.app.port = 9090' config.yaml
```

- `-i` writes the result back to the file and keeps comments and order.
  `+=`, `del()`, `|=` work as in jq.

**Remember:** `yq -i '...'`.
