`~/.bashrc` sets `INFOPATH` so that `info hello` opens the manual in
`~/info`. Since then, `info coreutils` shows a short man page instead of the
coreutils manual. Fix `~/.bashrc` so that both open their info manuals in a new
shell.
