`viewer` needs `libimg.so.1`, but only `lib/libimg.so.2` exists, a newer version
that keeps the same functions. There is no source. Make `viewer` use
`libimg.so.2` so that `./viewer` runs.
