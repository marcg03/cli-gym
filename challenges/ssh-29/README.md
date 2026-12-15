# Answer: Stop offering every key to a server

```sh
Host git.gym
    IdentityFile ~/.ssh/id_git
    IdentitiesOnly yes
```

- The server counts each key offered as a failed try and closes the
  connection after `MaxAuthTries` (6 by default).
- `IdentityFile` alone isn't enough: ssh still offers every key in the agent
  first. `IdentitiesOnly yes` stops that.
- On the command line: `ssh -o IdentitiesOnly=yes -i ~/.ssh/id_git git.gym`.

**Remember:** `IdentitiesOnly yes` limits ssh to the IdentityFile keys, even with an agent.
