# Answer: Fix permissions ssh rejects

```sh
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_gym      # .pub files may be 644
```

- ssh refuses private keys others can read. On servers, sshd's `StrictModes`
  also ignores `authorized_keys` if it or your home is writable by others.

**Remember:** `~/.ssh` 700, private keys 600.
