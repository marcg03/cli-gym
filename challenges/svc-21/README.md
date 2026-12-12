# Answer: Find the boot target

```sh
systemctl get-default > out.txt
```

- Targets group units: `multi-user.target` is a normal server, `graphical.target`
  adds a desktop, `rescue.target` a minimal system.
- `systemctl set-default name.target` changes it, `systemctl isolate` switches now.

**Remember:** `systemctl get-default`.
