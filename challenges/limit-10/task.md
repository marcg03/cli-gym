`./test.sh` starts a server in the background and then hangs. `timeout 2 ./test.sh` ends the
script, but the server keeps running. Run `./test.sh` from your shell, in the foreground, so
that after 2 seconds it and everything it started are gone.
