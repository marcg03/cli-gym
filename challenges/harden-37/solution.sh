mkdir -p /etc/systemd/system/app.service.d
printf '[Service]\nDynamicUser=yes\nStateDirectory=app\nPrivateNetwork=yes\nPrivateDevices=yes\nProtectHome=yes\nProtectKernelTunables=yes\nProtectKernelModules=yes\nProtectKernelLogs=yes\nProtectControlGroups=yes\nProtectClock=yes\nProtectHostname=yes\nRestrictNamespaces=yes\nRestrictAddressFamilies=AF_UNIX\nLockPersonality=yes\nMemoryDenyWriteExecute=yes\nRestrictRealtime=yes\nSystemCallArchitectures=native\nSystemCallFilter=@system-service\nCapabilityBoundingSet=\n' > /etc/systemd/system/app.service.d/override.conf
systemctl daemon-reload
systemctl restart app
sleep 3
