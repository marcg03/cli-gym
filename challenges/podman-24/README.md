# Answer: Fix a limit a normal user's container can't have

```sh
cat /sys/fs/cgroup/user.slice/user-1000.slice/user@1000.service/cgroup.controllers
mkdir -p /etc/systemd/system/user@.service.d
cat > /etc/systemd/system/user@.service.d/delegate.conf <<'EOF'
[Service]
Delegate=cpu cpuset memory pids
EOF
systemctl daemon-reload
systemctl restart user@1000
su - alice -c ./run.sh
```

- systemd: `alice`'s containers live below their own systemd, `user@1000.service`. `Delegate=`
  gives that subtree to the user, with only the controllers it lists: by default `cpu`,
  `memory` and `pids`.
- Kernel: a group can only use the controllers its parent hands down, so nothing
  below can add `cpuset`.
- Restarting `user@1000` ends what runs in it.

**Remember:** rootless limit refused: `Delegate=` in `user@.service.d`.
