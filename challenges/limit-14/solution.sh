systemctl set-property --runtime builds.slice MemoryMax=300M
systemd-run --scope --slice=builds ./web.sh
systemd-run --scope --slice=builds ./api.sh
