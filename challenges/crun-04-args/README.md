# Answer: Change what an OCI container runs

```sh
cd /root/bundle
jq '.process.args = ["hostname"]' config.json > c && mv c config.json
crun run once > /root/out.txt
```

- `process.args` is the command (no shell unless you run one), with `env`,
  `cwd` and `user` next to it. The hostname comes from `hostname` in the config.

**Remember:** `process.args` in config.json.
