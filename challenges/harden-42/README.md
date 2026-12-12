# Answer: Apply a sandbox setting that does nothing

```sh
systemctl status app     # Warning: The unit file, source configuration file or drop-ins changed on disk
systemctl daemon-reload
systemctl restart app
```

- systemd reads unit files at `daemon-reload` (which `systemctl edit` runs for
  you), and a service gets its sandbox when it starts: both are needed.

**Remember:** Sandbox settings need `daemon-reload` and a restart.
