mkdir -p /etc/systemd/system/greeter.service.d
printf '[Service]\nEnvironment=GREETING=hi\n' > /etc/systemd/system/greeter.service.d/override.conf
systemctl daemon-reload
systemctl restart greeter
sleep 2
