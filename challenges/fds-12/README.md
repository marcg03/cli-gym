# Answer: Send only the new lines of a log

```sh
while sleep 1; do
  ./send              # reads on from where the last round stopped
done < app.log        # opened once, for the whole loop
```

- `./send < app.log` opens the file anew each round, so it starts at 0 each time.
  After `done`, the file is opened once and every `send` inherits that same open
  file, with the position the previous one left.
- End of file is not a state of the open file. It only means "nothing after the
  position right now", so once lines are added, the next read gets them.
- `exec 3< app.log` before the loop and `./send <&3` in it does the same, and leaves
  the loop's standard input alone.
- The position dies with the script. To go on in a later run, save the `pos:` of
  `/proc/self/fdinfo/N` in a file and start with `tail -c +$((pos + 1))`.
- If the log is emptied, the position is past its end and nothing is sent until the
  log outgrows it. `tail -F` notices that and starts over.

**Remember:** open once outside the loop, and each round reads only what is new.
