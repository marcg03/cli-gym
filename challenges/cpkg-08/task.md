`result/bin/motd` prints `cannot open /usr/share/motd/message.txt`: the C code
hardcodes that path, and the file is installed to the output instead. Fix it
in `default.nix`, without editing the C file.

