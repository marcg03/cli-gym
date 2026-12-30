# Answer: Limit every user, whoever logs in

```sh
mkdir -p /etc/systemd/system/user-.slice.d
cat > /etc/systemd/system/user-.slice.d/50-tasks.conf <<'EOF'
[Slice]
TasksMax=500
EOF
systemctl daemon-reload
```

- systemd: a drop-in folder whose name ends at a dash applies to every unit whose name
  starts that way: `user-1000.slice`, `user-1001.slice`...
- `TasksMax=` on `user.slice` would be one limit for all users together.
- On most distros systemd ships one itself, `10-defaults.conf`, with `TasksMax=33%`.
  NixOS leaves it out.

**Remember:** `/etc/systemd/system/user-.slice.d/*.conf`.
