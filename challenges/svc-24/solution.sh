systemctl start user@0.service
mkdir -p ~/.config/systemd/user
printf '[Service]\nExecStart=/run/current-system/sw/bin/sleep infinity\n' > ~/.config/systemd/user/nap.service
systemctl --user -M root@ daemon-reload
systemctl --user -M root@ start nap
