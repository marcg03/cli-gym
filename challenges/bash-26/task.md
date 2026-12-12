`ping.sh` reads `hosts.txt` but skips its last host, because the file does not end
with a newline. Fix the loop in `ping.sh` so it handles every host.
