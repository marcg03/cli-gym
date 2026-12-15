Run `/tmp/migrate.sh` in the session `job`, and make your own shell wait until it
has finished before it writes `done` to `out.txt`, using tmux itself to signal and wait
(no polling, no sleep).
