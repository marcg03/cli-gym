The running program `meter` (its binary is `/tmp/.gym/meter`) waits until its
global `int ready` is non-zero, then writes `/root/done.txt`. There is no gdb
here. Set `ready` to 1 in the running process.
