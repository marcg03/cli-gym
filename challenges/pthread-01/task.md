`workers.c` starts four threads, but `main` returns before they print. Make
`main` wait for all four, so that all four lines appear.
