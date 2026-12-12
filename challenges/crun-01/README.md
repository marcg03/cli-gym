# Answer: Make an OCI bundle's config

```sh
cd /root/bundle
crun spec           # writes config.json
jq .process.args config.json      # [ "sh" ]
```

- An OCI bundle is a folder with `config.json` (the runtime spec: process,
  mounts, namespaces, cgroups, seccomp...) and the root file system. Every OCI
  runtime (crun, runc, youki, gVisor's runsc) runs the same bundle.
- The default config runs `sh` on a terminal, with a read-only root.

**Remember:** `crun spec` (or `runc spec`) in the bundle folder.
