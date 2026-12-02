# Answer: Read the server's effective config

```sh
sshd -T | awk '$1 == "passwordauthentication" {print $2}' > out.txt
sshd -T | grep -i passwordauthentication
sshd -t        # only test the config for errors
```

- `-T` prints every setting after defaults, includes and `Match` blocks, in
  lower case. Run `sshd -t` before restarting sshd remotely, or risk locking
  yourself out.

**Remember:** `sshd -T` resolved config, `sshd -t` test.
