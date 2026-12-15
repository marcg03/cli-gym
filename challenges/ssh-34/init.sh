mkdir -p .ssh && chmod 700 .ssh
ssh-keygen -q -t ed25519 -N '' -f .ssh/id_ed25519
install -d -m 700 -o ops -g users /home/ops/.ssh
install -m 600 -o ops -g users .ssh/id_ed25519.pub /home/ops/.ssh/authorized_keys
printf 'Host *\n    StrictHostKeyChecking yes\n    BatchMode yes\n' > .ssh/config
: > .ssh/known_hosts
