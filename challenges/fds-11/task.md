Run `./loader &`. It loads `orders.csv` line by line, and hangs somewhere on the way
after a second or two, with the file still open. It prints nothing about it.

Without stopping it, save the number of bytes of `orders.csv` it has read so far
(only the number) to `out.txt`.
