# Answer: Copy files over a non-default port

```sh
scp -P 2222 -r reports ops@localhost:
```

- scp takes the port as capital `-P` (lower `-p` keeps times); ssh and sftp use
  `-p`. A `Port` line in `~/.ssh/config` avoids remembering which.

**Remember:** scp `-P port`, ssh `-p port`.
