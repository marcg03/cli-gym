# Answer: Share one connection between sessions

```
Host *
    ControlMaster auto
    ControlPath ~/.ssh/cm/%r@%h:%p
    ControlPersist 10m
```

- The first connection becomes the master; later ssh, scp and git reuse it with
  no new handshake. `ssh -O check host` / `-O exit` talk to the master. The
  folder must exist.

**Remember:** `ControlMaster auto` + `ControlPath` + `ControlPersist`.
