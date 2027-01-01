Open a shell in which everything you run shares one limit of 200 MiB of memory. When a command in
it goes over the limit, only that command is killed: systemd must not end the shell with
it, as it does by default. Run `./build.sh` and `./test.sh` in that shell, then leave it.
