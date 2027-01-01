`./run.sh` runs `./build.sh` with a memory limit of 200 MiB. On a laptop with swap, a build
that goes over isn't killed: it runs on for hours, with the disk busy. Edit
`run.sh` so that such a build is killed instead, with the same limit, then run it.
