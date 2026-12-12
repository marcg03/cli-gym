The service `deploy` (running as `alice`) fails at its `sudo` step (see its
log), though the same `sudo` works for `alice` in a shell. Make
`systemctl start deploy` succeed without changing the command it runs.
