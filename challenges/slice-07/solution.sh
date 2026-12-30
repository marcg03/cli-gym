mkdir -p /etc/systemd/system/dump.service.d
printf '[Service]\nSlice=batch-nightly.slice\n' > /etc/systemd/system/dump.service.d/override.conf
systemctl daemon-reload
systemctl restart dump
