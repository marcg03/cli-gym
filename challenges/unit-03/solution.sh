mkdir -p /etc/systemd/system/flaky.service.d
printf '[Service]\nRestart=on-failure\n' > /etc/systemd/system/flaky.service.d/restart.conf
systemctl daemon-reload
systemctl start flaky
