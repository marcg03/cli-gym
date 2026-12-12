# Answer: Start an OCI container in the background

```sh
cd /root/bundle
crun run -d demo        # --detach
crun list               # demo  PID  running  /root/bundle
```

- `crun run` creates and starts in one step (`create` then `start` separately
  lets a manager set things up between). The bundle is the current folder or
  `--bundle DIR`.

**Remember:** `crun run -d ID` in the bundle.
