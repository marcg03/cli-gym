pkill -x ssh-agent 2>/dev/null; rm -f /tmp/agent.sock
ssh-keygen -q -t ed25519 -N '' -C ana@gym -f id_ana
