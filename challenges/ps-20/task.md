`app.pid` holds the PID of the app, saved from ps. Yet
`ps -o etimes= -p "$(cat app.pid)"` fails with `error: improper list`. Save how
many seconds the app has been running, a whole number, to `out.txt`.
