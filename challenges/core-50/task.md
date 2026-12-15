`app` crashed last week and left `core`. `app` has been rebuilt since; each
release's binary and source are in `releases/`. gdb on `./app core` points at
a line that can't crash. Save the number of the line that really crashed, in
the source of the release that crashed, to `out.txt`.
