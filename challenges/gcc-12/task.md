`fill.c` writes past the end of its memory but runs fine. Build and run it with
gcc's address checker, and save the kind of error it reports (like
`stack-use-after-return`) to `out.txt`.
