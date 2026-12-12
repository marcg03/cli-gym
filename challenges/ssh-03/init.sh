ssh-keygen -q -t ed25519 -N '' -C ana@gym -f id_ana
cp id_ana.pub /tmp/.orig
rm id_ana.pub
