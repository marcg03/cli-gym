printf '\n[Install]\nWantedBy=multi-user.target\n' >> /etc/systemd/system/backup.service
systemctl daemon-reload
systemctl enable backup
