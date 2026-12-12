`server/` stands for the home folder of a server that lacks foot's terminfo
entry. Export foot's entry from this machine, with its extended capabilities,
and install it for the server's user, so that `TERMINFO_DIRS= HOME=server
tput -T foot colors` works.
