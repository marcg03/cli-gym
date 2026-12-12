`/etc/security/limits.conf` gives `alice` 4096 open files and su's stack runs
`pam_limits`, yet `su alice -c 'ulimit -n'` shows the default. Make it work.
