# Answer: See how far a job has got

```sh
pid=$(pgrep -x loader)
ls -l /proc/$pid/fd                                        # 3 -> /root/orders.csv
awk '/^pos:/ { print $2 }' /proc/$pid/fdinfo/3 > out.txt
```

- The kernel keeps the position of every open file and shows it in
  `/proc/PID/fdinfo/N`, with the fd number from `/proc/PID/fd`. Linux only.
- `lsof -o -p PID` shows it too, in the OFFSET column (`0t` means decimal).
- Divide by the file's size for a percentage. Run it twice to tell a slow job from
  a stuck one.
- `head -c "$pos" orders.csv | tail -n 1` shows the last line it read, so often the
  one it hangs on.
- Programs that read in blocks are up to a block further than the data they have
  handled. The shell's `read` moves the position back to the end of its line.

**Remember:** `/proc/PID/fdinfo/N`, line `pos:`, is how far a process is in a file.
