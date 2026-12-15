`agent` was built on a build server and still searches
`/home/builder/work/lib` for its libraries, a folder that anyone could create on
the machines it runs on. Remove every library search path from `agent`; it
still has to run.
