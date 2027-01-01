`./run.sh` runs `./build.sh` in the unit `build.scope`, with a time limit. It worked once, until a
build took too long and was stopped. Now it always says
`Unit build.scope was already loaded or has a fragment file`, though no build is
running. Edit `run.sh` so that it works every time, with the same name and limit.
