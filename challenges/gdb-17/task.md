`reporter` prints old crash reports, then crashes itself. Its own output looks
like a gdb backtrace, so cutting the function name out of gdb's text is fragile.
Have gdb's built-in Python print just the name of the function `reporter`
crashes in, and save that name to `out.txt`.
