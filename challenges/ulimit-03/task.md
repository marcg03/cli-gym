Run `./grow.sh` with a file size limit of 1 KiB (ulimit counts in 1024-byte
blocks) applied only to it, not to your shell. It should then fail to write its
big file.
