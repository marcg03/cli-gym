You came in over ssh from a kitty terminal, and `clear`, `less` and `tput
colors` fail here with `unknown terminal type`. Make them work without
changing `TERM`. kitty's terminfo source is in `xterm-kitty.ti`.
