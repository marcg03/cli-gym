# Answer: Start a service at every boot

```sh
systemctl enable backup
```

- `enable` links the unit into the target named in its `[Install]` section
  (`WantedBy=`), so it starts at boot. It doesn't start it now.

**Remember:** `enable` is for boot, `start` is for now.
