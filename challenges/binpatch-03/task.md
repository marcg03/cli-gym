`batch` refuses more than 10 items, a limit compiled into its code, and there
is no source. By changing exactly one byte of the file `batch`, make it accept
up to 100 items, so that `./batch 50` succeeds.
