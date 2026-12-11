Write `/root/box.sh`, which runs its arguments (`"$@"`) under a Landlock rule set
made with `setpriv`: everything may be read and run, nothing may be written,
created or deleted.
