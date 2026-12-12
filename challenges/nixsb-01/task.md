Write `/root/probe.nix`: a `builtins.derivation` with the builder `/bin/sh` whose
output is a file listing the entries of `/` as the builder sees them, one path
per line (like `/bin`). The sandbox has no `ls`: use the shell. Build it, and
copy its output to `out.txt`.
