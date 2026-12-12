mkdir -p /etc/systemd/system/ledger.service.d
printf '[Service]\nLimitCORE=infinity\n' > /etc/systemd/system/ledger.service.d/core.conf
systemctl daemon-reload
systemctl start ledger || true
sleep 2
