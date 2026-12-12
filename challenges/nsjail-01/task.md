Write `/root/box.sh`, which runs its arguments (`"$@"`) once with `nsjail`, with
the machine's `/` as its (read-only) root, keeping your `PATH`, and printing
only fatal nsjail messages.
