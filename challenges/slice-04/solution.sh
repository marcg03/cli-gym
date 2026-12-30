mkdir -p /etc/systemd/system/report.service.d
printf '[Service]\nSlice=batch.slice\n' > /etc/systemd/system/report.service.d/override.conf
systemctl daemon-reload
systemctl restart report
