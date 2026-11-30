eval "$(ssh-agent)" >/dev/null
ssh-add -q
ssh -A ops@localhost 'ssh-add -l > keys.txt'
