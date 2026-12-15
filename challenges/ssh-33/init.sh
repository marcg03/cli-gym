mkdir -p .ssh && chmod 700 .ssh
ssh-keygen -q -t ed25519 -N '' -f .ssh/id_ed25519
install -d -m 700 -o ops -g users /home/ops/.ssh
install -m 600 -o ops -g users .ssh/id_ed25519.pub /home/ops/.ssh/authorized_keys
printf 'Host *\n    StrictHostKeyChecking accept-new\n' > .ssh/config
install -d -o ops -g users "/home/ops/my reports" /home/ops/my /home/ops/reports
for f in q1.txt q2.txt summary.md; do install -o ops -g users /dev/null "/home/ops/my reports/$f"; done
install -o ops -g users /dev/null /home/ops/my/notes.txt
install -o ops -g users /dev/null /home/ops/reports/old.txt
