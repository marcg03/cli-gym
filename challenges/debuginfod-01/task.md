`builds/` holds unstripped builds of several programs. Start a debuginfod
server on port 8002 that serves their debug info, and leave it running, so that
`DEBUGINFOD_URLS=http://127.0.0.1:8002 debuginfod-find debuginfo builds/walk`
prints a path.
