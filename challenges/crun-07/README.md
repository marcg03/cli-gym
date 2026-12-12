# Answer: Read an OCI container's state

```sh
crun state demo | jq .pid > out.txt
```

- `state` prints the runtime's JSON for a container: `ociVersion`, `id`,
  `status` (creating, created, running, stopped), `pid`, `bundle`.

**Remember:** `crun state ID`.
