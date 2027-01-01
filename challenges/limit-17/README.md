# Answer: Fix a limited command that only runs once

```sh
systemd-run --scope --collect -u build -p RuntimeMaxSec=1 ./build.sh
```

- systemd keeps a unit that failed, so that you can read why (`systemctl status
  build.scope`). Its name stays taken.
- `systemctl reset-failed build.scope` frees it once. `--collect` (`-G`) drops the unit when
  it ends, failed or not.
- A scope fails when a time or memory limit ends it. systemd doesn't see
  the exit status of a scope's command.

**Remember:** a fixed name with `-u`: add `--collect`.
