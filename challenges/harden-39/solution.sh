mkdir -p /etc/systemd/system/app.service.d
printf '[Service]\nProtectHome=tmpfs\nBindReadOnlyPaths=/root/app.conf\n' > /etc/systemd/system/app.service.d/override.conf
systemctl daemon-reload
systemctl restart app
sleep 3
