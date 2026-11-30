mkdir -p /run/systemd/system/worker.service.d
printf '[Service]\nSystemCallFilter=\nSystemCallFilter=~@reboot @swap @mount\n' > /run/systemd/system/worker.service.d/filter.conf
systemctl daemon-reload
systemctl restart worker
