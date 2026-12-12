Someone added a line to `/etc/pam.d/su` to log failed attempts to
`/var/log/su-failed.log`. Since then, nobody but root can `su`, even with the
right password. Fix it and keep the logging of failures.
