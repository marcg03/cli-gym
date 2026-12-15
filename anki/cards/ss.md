# ss (iproute2)

## selectors
Which ss options pick the kind of socket?
---
`-t` TCP, `-u` UDP, `-x` Unix, `-w` raw, `-4`/`-6` family. Combine them:
`ss -tu`. Default (no option) lists all established non-listening sockets
of every kind.

## state-options
What do `-l` and `-a` do in ss?
---
`-l`: only listening sockets (TCP `LISTEN`, and bound UDP in state `UNCONN`).
`-a`: all states, listening and non-listening. Without either, ss shows
connected sockets only, so UDP servers don't appear at all.

## common
What does `ss -tulpn` show?
---
TCP and UDP (`-tu`) listening (`-l`) sockets with the owning process (`-p`,
as `users:(("nginx",pid=812,fd=6))`) and numeric addresses and ports
(`-n`, no /etc/services names). The usual "what listens here" command. `-p`
needs root to see other users' processes.

## columns (medium)
What do Recv-Q and Send-Q mean in ss?
---
On a connection: bytes received but not yet read by the program (Recv-Q),
and sent but not yet acknowledged by the peer (Send-Q). On a listening
socket: connections waiting for accept() (Recv-Q) and the backlog limit
(Send-Q). A growing Recv-Q means the program can't keep up.

## filters
How do you filter ss output by state and port?
---
`ss -tn state established '( dport = :443 or sport = :443 )'`. States:
`established`, `listening`, `time-wait`, `close-wait`, `syn-sent`, groups
`connected`, `synchronized`. Expressions: `sport`, `dport`, `src`, `dst`
(`dst 10.0.0.0/8`) with `= != < > <= >=`, `and`/`or`/`not`. ss filters in
the kernel, faster than grep.

## details (medium)
Which ss options show more about each socket?
---
`-e` extended (uid, inode, cookie), `-o` timers (keepalive, retransmit),
`-i` TCP internals (rtt, cwnd, retransmits, congestion algorithm), `-m`
socket memory, `-H` no header line, `-s` summary counts per protocol and
state.

## kernel-side
Where does ss get its data, and why is it faster than netstat?
---
It asks the kernel over netlink (sock_diag), which can filter inside the
kernel. netstat parses the text files in `/proc/net/tcp` and friends. Both
only show sockets of the current network namespace.

## time-wait (react)
Thousands of `TIME-WAIT` sockets in `ss -s`. Is that a problem?
---
Usually not: TIME-WAIT is the normal end of a connection on the side that
closed first, kept ~60 s so late packets don't confuse a new connection.
Many short-lived outgoing connections create lots of them. Real trouble is
`CLOSE-WAIT` piling up: the program never closes sockets the peer closed.

## kill (hard)
Can ss close a connection?
---
`ss -K` (`--kill`) with a filter closes matching sockets
(`ss -K dst 10.0.0.9 dport = :5432`), if the kernel has
`CONFIG_INET_DIAG_DESTROY` and you are root. A way to drop one stuck
connection without restarting the program.
