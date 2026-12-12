In `~/.ssh/config`, make ssh share connections for all hosts: control sockets in
`~/.ssh/cm/`, kept open 10 minutes after the last session. Then connect once to
`ops@localhost` so the shared connection exists.
