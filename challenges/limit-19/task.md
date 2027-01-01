You forgot the limit: the process started with the command `sleep 4242` (`4242` is its
argument, not a PID) is already running, in no unit of its own. Without restarting it, ask
systemd to put it in a new unit, `late.scope`, with a memory limit of 200 MiB.
