`fake.c` replaces `time()` so programs think it is 2000-01-01, but
`LD_PRELOAD=./fake.so ./stamp` still prints today's date. Change `fake.c` so
that, built as `fake.so` and preloaded, it makes `stamp` print `2000-01-01`.
