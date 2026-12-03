`/opt/bin/id` is setuid root. Run it as `alice` so that the setuid bit has no
effect, using one option of `setpriv`, and save what `/opt/bin/id -u` prints to
`out.txt`.
