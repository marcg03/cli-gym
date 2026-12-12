printf '[Timer]\nOnCalendar=*-*-* 02:00:00\n\n[Install]\nWantedBy=timers.target\n' > /etc/systemd/system/backup.timer
systemctl daemon-reload
systemctl enable --now backup.timer
