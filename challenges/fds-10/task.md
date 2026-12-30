`./start.sh` starts a server in the background that keeps writing to `app.log`.
`./rotate.sh` copies the log to `app.log.1` and empties `app.log` while the server
runs. But at the server's next line, `app.log` is as big as before, and it starts
with thousands of NUL bytes. Run both and look at the size and the first bytes.

Fix `start.sh`, and nothing else, so that after `./rotate.sh` the log holds only the
new lines.
