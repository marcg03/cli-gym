mkdir -p /etc/containers/systemd
printf '[Container]\nImage=localhost/gym-app:1\nExec=sleep 1000\n' > /etc/containers/systemd/web.container
systemctl daemon-reload
systemctl start web
