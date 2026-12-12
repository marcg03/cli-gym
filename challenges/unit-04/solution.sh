mkdir -p /etc/systemd/system/report.service.d
printf '[Service]\nEnvironmentFile=/root/report.env\n' > /etc/systemd/system/report.service.d/env.conf
systemctl daemon-reload
systemctl restart report
sleep 2
