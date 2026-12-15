mkdir -p .ssh && chmod 700 .ssh
ssh-keygen -q -t ed25519 -N '' -f .ssh/id_ed25519
install -d -m 700 -o ops -g users /home/ops/.ssh
install -m 600 -o ops -g users .ssh/id_ed25519.pub /home/ops/.ssh/authorized_keys
printf 'Host *\n    StrictHostKeyChecking accept-new\n' > .ssh/config
printf 'localhost\n127.0.0.1\n127.0.0.2\n' > hosts.txt
cat > report.sh <<'EOF'
#!/bin/sh
# One line per host: the host and the user we are there.
while read -r h; do
  echo "$h $(ssh ops@"$h" whoami)"
done < hosts.txt
EOF
chmod +x report.sh
