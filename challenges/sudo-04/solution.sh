echo 'alice ALL=(root) NOPASSWD: /run/current-system/sw/bin/systemctl restart greeter' >> /etc/sudoers
visudo -c
