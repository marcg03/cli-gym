A deploy left the site in maintenance mode: something in it ran
`touch maintenance.flag`. `trace.txt` is strace's log of the programs that deploy
ran. Save the command that started this `touch` to `out.txt`: the program and its
arguments on one line, separated by spaces, like `cp -r src /srv/www`.
