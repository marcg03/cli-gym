`./run.sh` was meant to hold the build to 200 MiB. But `./build.sh` starts four compilers, and
together they use 600 MiB without hitting any limit. Edit `run.sh` so that
all of them share 200 MiB, then run it.
