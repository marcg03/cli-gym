`events.json` is an array of log lines. Save, for each `USER logged in from IP` line,
an object `{"user": ..., "ip": ...}`, one compact object per line, to `out.txt`.
