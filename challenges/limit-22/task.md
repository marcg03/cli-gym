`./run.sh` starts `./build.sh` in a tmux session named `build`, and limits all panes of that session
to 300 MiB of memory together, also the ones you open later. Yesterday that worked. Today you
have another tmux session open, `mail`, and the build runs without the limit.

Run it and find out why. Then fix `run.sh` so that the limit holds for the whole session `build`,
while `mail` stays open and outside the limit. `pkill build.sh` ends a build, so that you can run
`./run.sh` again.
