mkdir -p /etc/systemd/coredump.conf.d
printf '[Coredump]\nStorage=external\n' > /etc/systemd/coredump.conf.d/keep.conf
systemctl start ledger || true
sleep 2
