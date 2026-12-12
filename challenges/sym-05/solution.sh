mkdir -p /run/systemd/system/indexer.service.d
printf '[Service]\nLimitNOFILE=4096\n' > /run/systemd/system/indexer.service.d/limit.conf
systemctl daemon-reload
systemctl restart indexer
