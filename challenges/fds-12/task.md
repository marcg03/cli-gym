`ship.sh` runs `./send` every second to send `app.log` to a log server. `send` passes
on whatever is on its standard input (here it just adds it to `sent.log`). But each
round sends the whole log again.

Fix `ship.sh` so that each round sends only the lines added to `app.log` since the
round before: the first round everything, a round with nothing new nothing. Change
only redirections: no extra commands, counters or files.

To try it, run `./ship.sh &`, add lines to `app.log` and look at `sent.log`.
