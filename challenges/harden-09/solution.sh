mkdir -p /etc/systemd/system/app.service.d
printf '[Service]\nBindReadOnlyPaths=/srv/conf/app.conf:/etc/app.conf\n' > /etc/systemd/system/app.service.d/override.conf
systemctl daemon-reload
systemctl restart app
sleep 3
