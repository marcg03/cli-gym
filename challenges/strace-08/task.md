`strace -p` on the running `worker` fails with `Operation not permitted`, even
as root. Another process already has hold of it. Save that process's name to
`out.txt`.
