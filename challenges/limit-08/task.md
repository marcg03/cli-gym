`TARGET=release ./build.sh` works. `TARGET=release ./run.sh` should do the same with a memory
limit of 200 MiB, but it fails: the build starts in the wrong folder, and without `TARGET`. Fix
`run.sh` so that the build gets everything from your shell, whatever
the variable, then run it that way.
