# Answer: Load a changed unit file

```sh
systemctl daemon-reload
systemctl restart greeter
```

- systemd reads unit files at boot. After editing one, `daemon-reload` makes it
  read them again. systemctl warns `changed on disk` until you do.
- Reloading doesn't restart anything: the restart applies the new version.

**Remember:** edit, `daemon-reload`, restart.
