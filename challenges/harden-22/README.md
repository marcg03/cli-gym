# Answer: Hide other processes from a service

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   ProtectProc=invisible
systemctl restart app
```

- Mounts `/proc` with `hidepid=invisible`: other users' processes are absent.
  `noaccess` shows them but denies their details; `ptraceable` shows what the
  service could ptrace.
- `ProcSubset=pid` also hides everything in `/proc` that isn't a process
  (`meminfo`, `sys`...).

**Remember:** `ProtectProc=invisible` (`hidepid=`).
