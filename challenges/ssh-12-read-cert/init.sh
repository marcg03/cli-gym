ssh-keygen -q -t ed25519 -N '' -C gym-ca -f ca
ssh-keygen -q -t ed25519 -N '' -C ana@gym -f id_ana
ssh-keygen -q -s ca -I ana -n ana,deploy,backup -V +1w id_ana.pub
