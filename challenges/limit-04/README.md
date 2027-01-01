# Answer: Limit a command without being root

```sh
systemd-run --user --scope -p MemoryMax=200M ./build.sh
```

- Each logged-in user has a systemd of their own, `user@UID.service`. Without `--user`
  you ask the system's, which wants an administrator.
- The system's systemd lets yours manage memory, CPU and process limits below it
  (`Delegate=`).

**Remember:** everyday use is `systemd-run --user --scope -p ...`.
