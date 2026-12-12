mkdir -p /etc/systemd/system/app.service.d
printf '[Service]\nSystemCallFilter=@system-service\n' > /etc/systemd/system/app.service.d/override.conf
systemctl daemon-reload
systemctl restart app
sleep 3
