mkdir -p /etc/systemd/system/greeter.service.d /run/systemd/system/greeter.service.d
printf '[Service]\nEnvironment=GREETING=hacked\n' > /etc/systemd/system/greeter.service.d/override.conf
printf '[Service]\nEnvironment=COLOR=red\n' > /run/systemd/system/greeter.service.d/50-color.conf
systemctl daemon-reload
systemctl restart greeter
