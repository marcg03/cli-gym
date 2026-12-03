# Process groups and sessions

## process-group
What is a process group?
---
A set of processes that receive terminal signals together, identified by its
leader's PID (PGID). A shell puts each job, such as a whole pipeline, in its own
group.

## session
What is a session?
---
A set of process groups, usually one login, identified by its leader's PID
(SID). A session has at most one controlling terminal.

## foreground (medium)
What is the foreground process group?
---
The one group of the session that the terminal sends Ctrl-C, Ctrl-Z and Ctrl-\
signals to, and that may read from the terminal. Background groups reading it
get SIGTTIN and stop.

## setsid
What does `setsid()` do?
---
Starts a new session and process group, with the caller as leader of both, and
no controlling terminal. Daemons and `setsid cmd` use it.

## daemon (medium)
How does a classic daemon detach from the terminal?
---
fork (the parent exits), `setsid()`, fork again so it can never regain a
terminal, `chdir /`, close or redirect fds 0 to 2. Under systemd a service just
stays in the foreground.

## hangup (medium)
What happens to a session when its terminal closes?
---
The kernel sends SIGHUP (then SIGCONT) to the foreground process group; the
shell, as session leader, sends SIGHUP to its jobs too.

## pty
What is a pseudo-terminal?
---
A pair of devices emulating a terminal: the terminal emulator or sshd holds the
master side, the shell gets the slave, `/dev/pts/N`.
