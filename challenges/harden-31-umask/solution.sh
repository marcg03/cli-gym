mkdir -p /etc/systemd/system/app.service.d
printf '[Service]\nUMask=0077\n' > /etc/systemd/system/app.service.d/override.conf
systemctl daemon-reload
systemctl restart app
sleep 3
