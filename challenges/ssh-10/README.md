# Answer: Load a key into an agent

```sh
eval "$(ssh-agent -a /tmp/agent.sock)"
ssh-add id_ana
ssh-add -l          # list loaded keys; -D removes all
```

- The agent keeps decrypted keys in memory, so you type a passphrase once.
  Programs find it through `SSH_AUTH_SOCK`, which the `eval` sets. `-a` picks
  the socket path; `ssh-add -t 1h` adds a key for a limited time.

**Remember:** `eval "$(ssh-agent)"`, `ssh-add`, `-l`.
