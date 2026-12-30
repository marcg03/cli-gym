mkdir -p /etc/systemd/system/user@.service.d
printf '[Service]\nDelegate=cpu cpuset memory pids\n' > /etc/systemd/system/user@.service.d/delegate.conf
systemctl daemon-reload
systemctl restart user@1000
su - alice -c ./run.sh
