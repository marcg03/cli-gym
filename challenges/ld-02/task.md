`cfgload` reads several config files. Write `spy.c`, a library that, preloaded
into `cfgload`, prints `open: PATH` to stderr for every file it opens with
`fopen`, and still opens them for real, so `cfgload` keeps working. Build it as
`spy.so`.
