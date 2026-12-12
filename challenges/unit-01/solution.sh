printf '[Unit]\nDescription=hello\n\n[Service]\nExecStart=/run/current-system/sw/bin/bash /root/hello.sh\n' > /etc/systemd/system/hello.service
systemctl daemon-reload
systemctl start hello
sleep 1
