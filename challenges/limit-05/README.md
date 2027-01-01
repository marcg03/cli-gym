# Answer: Limit a command in several ways, under a name

```sh
systemd-run --scope -u build -p MemoryMax=300M -p CPUQuota=50% ./build.sh
```

- One `-p` per setting.
- While it runs: `systemctl status build.scope` shows its processes and memory,
  `systemctl stop build.scope` ends them all. Type the `.scope`: a bare
  `build` means `build.service`.
- Without `-u`, the name is made up, such as `run-p457-i3068.scope`.

**Remember:** `-u NAME`, and one `-p` per limit.
