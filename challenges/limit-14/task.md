Run `./web.sh` and `./api.sh`, two builds you would start from two terminals, each with a command of
its own. Both go in the slice `builds.slice`, which doesn't exist yet, and it limits them to
300 MiB of memory together.
