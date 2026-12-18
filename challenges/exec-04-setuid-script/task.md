`/opt/bin/report` is a setuid-root script that should show `alice` the root-only
file `/root/report.txt`, yet she gets "Permission denied". Save to `out.txt`
the real uid (line 1) and the effective uid (line 2) that the script runs with
when `alice` starts it.
