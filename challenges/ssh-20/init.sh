mkdir -p .ssh && chmod 700 .ssh
ssh-keygen -q -t ed25519 -N '' -f .ssh/id_ed25519
printf 'Host *\n    StrictHostKeyChecking accept-new\n' > .ssh/config
install -d -m 700 -o ops -g users /home/ops/.ssh
install -m 600 -o ops -g users .ssh/id_ed25519.pub /home/ops/.ssh/authorized_keys
ssh-keygen -q -t ed25519 -N '' -C gym-ca -f ca
cp ca.pub /var/lib/gym/user_ca.pub
: > /home/ops/.ssh/authorized_keys
