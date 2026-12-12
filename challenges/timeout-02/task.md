`./stubborn.sh` ignores the TERM signal, so `timeout 2 ./stubborn.sh` never ends.
Run it so that it is force-killed 1 second after the 2-second TERM, and save the
exit status to `out.txt`.
