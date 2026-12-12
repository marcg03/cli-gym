mkdir -p /etc/systemd/system/setup.service.d
printf '[Service]\nType=oneshot\nRemainAfterExit=yes\n' > /etc/systemd/system/setup.service.d/oneshot.conf
systemctl daemon-reload
systemctl start setup
