`./backup.sh` takes an hour. Start it with at most 200 MiB of memory so that you get your prompt
back at once, and it goes on when you close the terminal, with its output in the
journal. It must run in `/root`, where it finds its files, as the unit
`backup.service`.
