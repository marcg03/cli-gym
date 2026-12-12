mkdir -p /etc/systemd/system/worker.service.d
printf '[Service]\nUser=alice\n' > /etc/systemd/system/worker.service.d/user.conf
systemctl daemon-reload
systemctl restart worker
