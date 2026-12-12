# Answer: Stop and remove an OCI container

```sh
crun kill demo KILL     # default signal: SIGTERM
crun delete demo        # or: crun delete -f demo
```

- A container's state lives on after its process ends (`stopped`) until
  `delete`; `delete -f` kills and deletes at once.

**Remember:** `crun kill ID`, `crun delete ID`.
