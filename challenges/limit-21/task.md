Start a tmux session named `work` in which all panes together can use at most 300 MiB of memory,
also the panes you open later. It needs no root rights: use your user's own systemd. No tmux
server is running yet. The limit may be gone after a reboot.

Leave the session running, attached or not, for `gym check`.
