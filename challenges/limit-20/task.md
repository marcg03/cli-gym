`./run.sh` starts a long build, `./build.sh`, in a tmux session named `build`, so that it goes on
without your terminal. It also sets a memory limit of 200 MiB, but the build can still use more.

Run it and find out why the limit doesn't reach the build. Then fix `run.sh`: the build still runs
in the tmux session `build`, and it and everything it starts can use at most 200 MiB together.
`tmux kill-session -t build` ends a build, so that you can run `./run.sh` again.
