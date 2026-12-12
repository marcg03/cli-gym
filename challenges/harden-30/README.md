# Answer: Stop a service from making setuid files

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   RestrictSUIDSGID=yes
systemctl restart app
```

- A seccomp filter that fails `chmod`, `fchmod` and friends when they would set
  the setuid or setgid bit, so a hijacked service can't leave a backdoor.
- Its neighbors: `LockPersonality=yes`, `RestrictRealtime=yes`,
  `MemoryDenyWriteExecute=yes`.

**Remember:** `RestrictSUIDSGID=yes`.
