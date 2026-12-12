Trace `bash -c 'ls /nope 2>&1 >/dev/null; true'` with its children. Save the
`dup2` calls it makes, in order, one per line, as strace writes them (like
`dup2(5, 0)`), to `out.txt`.
