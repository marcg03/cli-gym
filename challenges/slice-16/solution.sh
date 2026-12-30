mkdir -p /etc/systemd/system/user-.slice.d
printf '[Slice]\nTasksMax=500\n' > /etc/systemd/system/user-.slice.d/50-tasks.conf
systemctl daemon-reload
