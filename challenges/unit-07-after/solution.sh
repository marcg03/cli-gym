mkdir -p /etc/systemd/system/app.service.d
printf '[Unit]\nAfter=db.service\nWants=db.service\n' > /etc/systemd/system/app.service.d/db.conf
systemctl daemon-reload
