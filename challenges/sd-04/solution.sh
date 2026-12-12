echo 'd /run/app 0750 root root -' > /etc/tmpfiles.d/app.conf
systemd-tmpfiles --create /etc/tmpfiles.d/app.conf
